-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93715853, "Mekanikal Arkfiend", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent: You can Special Summon 1 Normal Monster from your hand or Graveyard.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
