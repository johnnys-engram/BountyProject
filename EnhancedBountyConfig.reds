module EnhancedBounty.Config

// Enhanced Bounty Mod Settings Configuration
public class EnhancedBountyConfig {
  // === GENERAL SETTINGS ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "General")
  @runtimeProperty("ModSettings.displayName", "Enable Enhanced Bounties")
  @runtimeProperty("ModSettings.description", "Toggle the enhanced bounty system on/off")
  public let enableEnhancedBounties: Bool = true;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "General")
  @runtimeProperty("ModSettings.displayName", "Enable Debug Logging")
  @runtimeProperty("ModSettings.description", "Show detailed bounty calculation logs in the console")
  public let enableDebugLogging: Bool = false;

  // === PETTY CRIMES CATEGORY ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Petty Crimes")
  @runtimeProperty("ModSettings.displayName", "Petty Crimes Min Bounty")
  @runtimeProperty("ModSettings.description", "Minimum bounty for petty crimes (eddies)")
  @runtimeProperty("ModSettings.step", "1")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "100")
  public let pettyCrimesMin: Int32 = 8;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Petty Crimes")
  @runtimeProperty("ModSettings.displayName", "Petty Crimes Max Bounty")
  @runtimeProperty("ModSettings.description", "Maximum bounty for petty crimes (eddies)")
  @runtimeProperty("ModSettings.step", "1")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "100")
  public let pettyCrimesMax: Int32 = 25;

  // === MINOR ASSAULTS CATEGORY ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Minor Assaults")
  @runtimeProperty("ModSettings.displayName", "Minor Assaults Min Bounty")
  @runtimeProperty("ModSettings.description", "Minimum bounty for minor assaults (eddies)")
  @runtimeProperty("ModSettings.step", "5")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "200")
  public let minorAssaultsMin: Int32 = 20;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Minor Assaults")
  @runtimeProperty("ModSettings.displayName", "Minor Assaults Max Bounty")
  @runtimeProperty("ModSettings.description", "Maximum bounty for minor assaults (eddies)")
  @runtimeProperty("ModSettings.step", "5")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "200")
  public let minorAssaultsMax: Int32 = 65;

  // === FINANCIAL CRIMES CATEGORY ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Financial Crimes")
  @runtimeProperty("ModSettings.displayName", "Financial Crimes Min Bounty")
  @runtimeProperty("ModSettings.description", "Minimum bounty for financial crimes (eddies)")
  @runtimeProperty("ModSettings.step", "10")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "500")
  public let financialCrimesMin: Int32 = 55;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Financial Crimes")
  @runtimeProperty("ModSettings.displayName", "Financial Crimes Max Bounty")
  @runtimeProperty("ModSettings.description", "Maximum bounty for financial crimes (eddies)")
  @runtimeProperty("ModSettings.step", "10")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "500")
  public let financialCrimesMax: Int32 = 180;

  // === SERIOUS ASSAULTS CATEGORY ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Serious Assaults")
  @runtimeProperty("ModSettings.displayName", "Serious Assaults Min Bounty")
  @runtimeProperty("ModSettings.description", "Minimum bounty for serious assaults (eddies)")
  @runtimeProperty("ModSettings.step", "25")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "1000")
  public let seriousAssaultsMin: Int32 = 150;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Serious Assaults")
  @runtimeProperty("ModSettings.displayName", "Serious Assaults Max Bounty")
  @runtimeProperty("ModSettings.description", "Maximum bounty for serious assaults (eddies)")
  @runtimeProperty("ModSettings.step", "25")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "1000")
  public let seriousAssaultsMax: Int32 = 450;

  // === MURDER & TRAFFICKING CATEGORY ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Murder & Trafficking")
  @runtimeProperty("ModSettings.displayName", "Murder & Trafficking Min Bounty")
  @runtimeProperty("ModSettings.description", "Minimum bounty for murder and trafficking (eddies)")
  @runtimeProperty("ModSettings.step", "50")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "2000")
  public let murderTraffickingMin: Int32 = 400;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Murder & Trafficking")
  @runtimeProperty("ModSettings.displayName", "Murder & Trafficking Max Bounty")
  @runtimeProperty("ModSettings.description", "Maximum bounty for murder and trafficking (eddies)")
  @runtimeProperty("ModSettings.step", "50")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "2000")
  public let murderTraffickingMax: Int32 = 800;

  // === ORGANIZED CRIME CATEGORY ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Organized Crime")
  @runtimeProperty("ModSettings.displayName", "Organized Crime Min Bounty")
  @runtimeProperty("ModSettings.description", "Minimum bounty for organized crime (eddies)")
  @runtimeProperty("ModSettings.step", "100")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "3000")
  public let organizedCrimeMin: Int32 = 800;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Organized Crime")
  @runtimeProperty("ModSettings.displayName", "Organized Crime Max Bounty")
  @runtimeProperty("ModSettings.description", "Maximum bounty for organized crime (eddies)")
  @runtimeProperty("ModSettings.step", "100")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "3000")
  public let organizedCrimeMax: Int32 = 1500;

  // === CORPORATE/AI CRIMES CATEGORY ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Corporate & AI Crimes")
  @runtimeProperty("ModSettings.displayName", "Corporate/AI Crimes Min Bounty")
  @runtimeProperty("ModSettings.description", "Minimum bounty for corporate and AI crimes (eddies)")
  @runtimeProperty("ModSettings.step", "100")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "5000")
  public let corporateAICrimesMin: Int32 = 1000;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Corporate & AI Crimes")
  @runtimeProperty("ModSettings.displayName", "Corporate/AI Crimes Max Bounty")
  @runtimeProperty("ModSettings.description", "Maximum bounty for corporate and AI crimes (eddies)")
  @runtimeProperty("ModSettings.step", "100")
  @runtimeProperty("ModSettings.min", "1")
  @runtimeProperty("ModSettings.max", "5000")
  public let corporateAICrimesMax: Int32 = 2200;

  // === LEVEL SCALING SETTINGS ===
  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Newbie Min Scale (Levels 1-5)")
  @runtimeProperty("ModSettings.description", "Minimum scaling factor for levels 1-5 (percentage)")
  @runtimeProperty("ModSettings.step", "1.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let newbieLevelMinScale: Float = 1.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Newbie Max Scale (Levels 1-5)")
  @runtimeProperty("ModSettings.description", "Maximum scaling factor for levels 1-5 (percentage)")
  @runtimeProperty("ModSettings.step", "1.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let newbieLevelMaxScale: Float = 5.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Low-Level Min Scale (Levels 6-10)")
  @runtimeProperty("ModSettings.description", "Minimum scaling factor for levels 6-10 (percentage)")
  @runtimeProperty("ModSettings.step", "1.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let lowLevelMinScale: Float = 5.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Low-Level Max Scale (Levels 6-10)")
  @runtimeProperty("ModSettings.description", "Maximum scaling factor for levels 6-10 (percentage)")
  @runtimeProperty("ModSettings.step", "1.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let lowLevelMaxScale: Float = 15.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Mid-Level Min Scale (Levels 11-20)")
  @runtimeProperty("ModSettings.description", "Minimum scaling factor for levels 11-20 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let midLevelMinScale: Float = 15.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Mid-Level Max Scale (Levels 11-20)")
  @runtimeProperty("ModSettings.description", "Maximum scaling factor for levels 11-20 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let midLevelMaxScale: Float = 35.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Experienced Min Scale (Levels 21-30)")
  @runtimeProperty("ModSettings.description", "Minimum scaling factor for levels 21-30 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let experiencedLevelMinScale: Float = 35.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Experienced Max Scale (Levels 21-30)")
  @runtimeProperty("ModSettings.description", "Maximum scaling factor for levels 21-30 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let experiencedLevelMaxScale: Float = 55.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Dangerous Min Scale (Levels 31-40)")
  @runtimeProperty("ModSettings.description", "Minimum scaling factor for levels 31-40 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let dangerousLevelMinScale: Float = 55.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Dangerous Max Scale (Levels 31-40)")
  @runtimeProperty("ModSettings.description", "Maximum scaling factor for levels 31-40 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let dangerousLevelMaxScale: Float = 75.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Elite Min Scale (Levels 41-50)")
  @runtimeProperty("ModSettings.description", "Minimum scaling factor for levels 41-50 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let eliteLevelMinScale: Float = 75.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Elite Max Scale (Levels 41-50)")
  @runtimeProperty("ModSettings.description", "Maximum scaling factor for levels 41-50 (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let eliteLevelMaxScale: Float = 100.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Legendary Min Scale (Levels 50+)")
  @runtimeProperty("ModSettings.description", "Minimum scaling factor for levels 50+ (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let legendaryLevelMinScale: Float = 90.0;

  @runtimeProperty("ModSettings.mod", "Enhanced Bounties")
  @runtimeProperty("ModSettings.category", "Level Scaling")
  @runtimeProperty("ModSettings.displayName", "Legendary Max Scale (Levels 50+)")
  @runtimeProperty("ModSettings.description", "Maximum scaling factor for levels 50+ (percentage)")
  @runtimeProperty("ModSettings.step", "2.0")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "100.0")
  public let legendaryLevelMaxScale: Float = 100.0;
}