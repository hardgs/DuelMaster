-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63545861, "Constellar Meteor", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the turn this card is activated, if an opponent's monster battles a \"Constellar\" monster, and the opponent's monster is not destroyed, shuffle it into the Deck at the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
