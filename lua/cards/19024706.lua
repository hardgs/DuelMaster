-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19024706, "Hero Counterattack", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    description = "When an \"Elemental HERO\" monster you control is destroyed by battle: Your opponent chooses and reveals 1 random card from your hand, then, if it is an \"Elemental HERO\" monster, you destroy 1 monster your opponent controls and Special Summon the chosen monster.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "elemental hero" }, kind = "monster" }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
