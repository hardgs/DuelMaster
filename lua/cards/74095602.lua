-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74095602, "Change of Hero - Reflector Ray", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    description = "When an \"Elemental HERO\" Fusion Monster you control is destroyed by battle and sent to the Graveyard: Inflict damage to your opponent equal to its original Level x 300.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "elemental hero" }, kind = "monster", isFusion = true }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 300 })
    end,
  }
end)
