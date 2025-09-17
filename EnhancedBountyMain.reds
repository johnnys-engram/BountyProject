module EnhancedBounty.Core
import EnhancedBounty.Config.EnhancedBountyConfig

// Add field to store config
@addField(PlayerPuppet) public let enhancedBountyConfig: ref<EnhancedBountyConfig>;

// Initialize config on game attach
@wrapMethod(PlayerPuppet)
protected cb func OnGameAttached() -> Bool {
  wrappedMethod();
  
  // Only initialize if not already set
  if !IsDefined(this.enhancedBountyConfig) {
    this.enhancedBountyConfig = new EnhancedBountyConfig();
  }
}

// Clean up on detach
@wrapMethod(PlayerPuppet)
protected cb func OnDetach() -> Bool {
  wrappedMethod();
  this.enhancedBountyConfig = null;
}

@wrapMethod(BountyManager)
public static func SetBountyFromID(bountyID: TweakDBID, target: wref<NPCPuppet>) -> Bounty {
    let bounty: Bounty = wrappedMethod(bountyID, target);
    
    // Get player and check if enhanced bounties are enabled
    let player: ref<PlayerPuppet> = GetPlayer(target.GetGame());
    if !IsDefined(player) || !IsDefined(player.enhancedBountyConfig) {
        return bounty;
    }
    
    // Cache config reference for efficiency
    let config: ref<EnhancedBountyConfig> = player.enhancedBountyConfig;
    if !config.enableEnhancedBounties {
        return bounty;
    }
    
    let numTransgressions: Int32 = ArraySize(bounty.m_transgressions);
    let targetLevel: Int32 = GetEnhancedBountyNPCLevel(target);
    let originalBounty: Int32 = bounty.m_moneyAmount;
    
    if config.enableDebugLogging {
        LogChannel(n"DEBUG", "===============================================");
        LogChannel(n"DEBUG", s"BOUNTY CALCULATION START");
        LogChannel(n"DEBUG", s"Target Level: \(targetLevel) | Transgressions: \(numTransgressions) | Original Bounty: \(originalBounty) eddies");
        LogChannel(n"DEBUG", "===============================================");
    }
    
    let totalBounty: Int32 = 0;
    
    if (numTransgressions > 0) {
        let i: Int32 = 0;
        while i < numTransgressions {
            let transgressionID: TweakDBID = bounty.m_transgressions[i];
            let baseBountyValue: Int32 = GetEnhancedTransgressionBounty(transgressionID, config);
            let scaledBountyValue: Int32 = ScaleEnhancedBountyByLevel(baseBountyValue, targetLevel, config);
            let scalingPercent: Float = (Cast<Float>(scaledBountyValue) / Cast<Float>(baseBountyValue)) * 100.0;
            
            if config.enableDebugLogging {
                LogChannel(n"DEBUG", s"TRANSGRESSION [\(i+1)/\(numTransgressions)]: \(TDBID.ToStringDEBUG(transgressionID))");
                LogChannel(n"DEBUG", s"  -> Base Value: \(baseBountyValue) eddies");
                LogChannel(n"DEBUG", s"  -> Level \(targetLevel) Scaling: \(FloatToStringPrec(scalingPercent, 1))%");
                LogChannel(n"DEBUG", s"  -> Final Value: \(scaledBountyValue) eddies");
                LogChannel(n"DEBUG", "");
            }
            
            totalBounty += scaledBountyValue;
            i += 1;
        }
        
        if config.enableDebugLogging {
            LogChannel(n"DEBUG", s"CALCULATION SUMMARY:");
            LogChannel(n"DEBUG", s"  Total Calculated Bounty: \(totalBounty) eddies");
            LogChannel(n"DEBUG", s"  Original Game Bounty: \(originalBounty) eddies");
        }
    } else {
        if config.enableDebugLogging {
            LogChannel(n"DEBUG", "No transgressions found - using original bounty");
        }
    }
    
    bounty.m_moneyAmount = Max(bounty.m_moneyAmount, totalBounty);
    NPCPuppet.SetBountyObject(target, bounty);
    
    if config.enableDebugLogging {
        LogChannel(n"DEBUG", "===============================================");
        LogChannel(n"DEBUG", s"FINAL BOUNTY: \(bounty.m_moneyAmount) eddies");
        LogChannel(n"DEBUG", s"Change: \(bounty.m_moneyAmount - originalBounty) eddies (\(bounty.m_moneyAmount > originalBounty ? "INCREASED" : bounty.m_moneyAmount < originalBounty ? "DECREASED" : "NO CHANGE"))");
        LogChannel(n"DEBUG", "===============================================");
    }
    
    return bounty;
}

public func GetEnhancedBountyNPCLevel(target: wref<NPCPuppet>) -> Int32 {
    let statsSystem: ref<StatsSystem> = GameInstance.GetStatsSystem(target.GetGame());
    if IsDefined(statsSystem) {
        let level: Float = statsSystem.GetStatValue(Cast<StatsObjectID>(target.GetEntityID()), gamedataStatType.Level);
        if level > 0.0 {
            return Cast<Int32>(level);
        }
    }
    return 10; // Default fallback level
}

public func ScaleEnhancedBountyByLevel(baseBounty: Int32, level: Int32, config: ref<EnhancedBountyConfig>) -> Int32 {
    let scalingFactor: Float = 
        level <= 5  ? RandRangeF(config.newbieLevelMinScale / 100.0, config.newbieLevelMaxScale / 100.0) :
        level <= 10 ? RandRangeF(config.lowLevelMinScale / 100.0, config.lowLevelMaxScale / 100.0) :
        level <= 20 ? RandRangeF(config.midLevelMinScale / 100.0, config.midLevelMaxScale / 100.0) :
        level <= 30 ? RandRangeF(config.experiencedLevelMinScale / 100.0, config.experiencedLevelMaxScale / 100.0) :
        level <= 40 ? RandRangeF(config.dangerousLevelMinScale / 100.0, config.dangerousLevelMaxScale / 100.0) :
        level <= 50 ? RandRangeF(config.eliteLevelMinScale / 100.0, config.eliteLevelMaxScale / 100.0) :
                      RandRangeF(config.legendaryLevelMinScale / 100.0, config.legendaryLevelMaxScale / 100.0);
    
    return Max(Cast<Int32>(Cast<Float>(baseBounty) * scalingFactor), 1);
}

public func GetEnhancedTransgressionBounty(transgressionID: TweakDBID, config: ref<EnhancedBountyConfig>) -> Int32 {
    // Petty crimes
    if (Equals(transgressionID, t"Transgression.DrugPossession") ||
        Equals(transgressionID, t"Transgression.Trespassing") ||
        Equals(transgressionID, t"Transgression.CopyrightInfringement") ||
        Equals(transgressionID, t"Transgression.IllegalOrganicFood")) {
        return RandRange(config.pettyCrimesMin, config.pettyCrimesMax);
    }
    
    // Minor assaults
    if (Equals(transgressionID, t"Transgression.Assault") ||
        Equals(transgressionID, t"Transgression.Battery") ||
        Equals(transgressionID, t"Transgression.Occupation") ||
        Equals(transgressionID, t"Transgression.NetFraud") ||
        Equals(transgressionID, t"Transgression.Confinement")) {
        return RandRange(config.minorAssaultsMin, config.minorAssaultsMax);
    }
    
    // Financial crimes
    if (Equals(transgressionID, t"Transgression.DrugDealing") ||
        Equals(transgressionID, t"Transgression.Racketeering") ||
        Equals(transgressionID, t"Transgression.Blackmail") ||
        Equals(transgressionID, t"Transgression.GrandLarceny") ||
        Equals(transgressionID, t"Transgression.UnpaidDebt")) {
        return RandRange(config.financialCrimesMin, config.financialCrimesMax);
    }
    
    // Serious assaults
    if (Equals(transgressionID, t"Transgression.AttemptedMurder") ||
        Equals(transgressionID, t"Transgression.SexualAssault") ||
        Equals(transgressionID, t"Transgression.BodilyHarm") ||
        Equals(transgressionID, t"Transgression.AssaultPublicOfficial") ||
        Equals(transgressionID, t"Transgression.AssaultCorpo") ||
        Equals(transgressionID, t"Transgression.AssaultCop")) {
        return RandRange(config.seriousAssaultsMin, config.seriousAssaultsMax);
    }
    
    // Murder & trafficking
    if (Equals(transgressionID, t"Transgression.Murder") ||
        Equals(transgressionID, t"Transgression.Murder02") ||
        Equals(transgressionID, t"Transgression.MurderCop") ||
        Equals(transgressionID, t"Transgression.MurderCorpo") ||
        Equals(transgressionID, t"Transgression.MultipleHomocide") ||
        Equals(transgressionID, t"Transgression.FatalHitAndRun") ||
        Equals(transgressionID, t"Transgression.HumanTrafficking")) {
        return RandRange(config.murderTraffickingMin, config.murderTraffickingMax);
    }
    
    // Organized crime
    if (Equals(transgressionID, t"Transgression.HostageTaking") ||
        Equals(transgressionID, t"Transgression.KidnappingForRansom")) {
        return RandRange(config.organizedCrimeMin, config.organizedCrimeMax);
    }
    
    // Corporate/AI crimes
    if (Equals(transgressionID, t"Transgression.BlackwallViolation") ||
        Equals(transgressionID, t"Transgression.AidingAI") ||
        Equals(transgressionID, t"Transgression.EmancipationAI")) {
        return RandRange(config.corporateAICrimesMin, config.corporateAICrimesMax);
    }
    
    // Easter egg
    if (Equals(transgressionID, t"Transgression.q110_pizza_easter_egg")) {
        return 1;
    }
    
    // Default fallback
    return RandRange(12, 45);
}