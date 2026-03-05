// Aura/glow class calculator
function getAuraClass(payoutAmount) {
  if (payoutAmount >= 100) return 'aura-gold';
  if (payoutAmount >= 50) return 'aura-purple';
  if (payoutAmount >= 20) return 'aura-blue';
  return 'aura-grey';
}

function getAuraLabel(payoutAmount) {
  if (payoutAmount >= 100) return 'Legendary';
  if (payoutAmount >= 50) return 'Epic';
  if (payoutAmount >= 20) return 'Rare';
  return 'Common';
}
