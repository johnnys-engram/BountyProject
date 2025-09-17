module EnhancedBounty.Fixes

// Fix dead bounty display bug - allows enhanced bounty calculations to show on corpses
@wrapMethod(ScannerBountySystemGameController)
private final func UpdateGlobalVisibility() -> Void {
    // Force alive status before updating UI so bounty data displays properly
    this.m_isAlive = true;
    
    wrappedMethod();
}