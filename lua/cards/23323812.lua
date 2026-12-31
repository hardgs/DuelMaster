-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23323812, "Telepathic Power", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    description = "When a Psychic-Type monster you control is destroyed by battle with an opponent's attacking monster: Target the opponent's monster; destroy that target, and if you do, gain LP equal to the destroyed monster's ATK on the field.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ race = "Psychic", kind = "monster" }, g.event.card, g)) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
