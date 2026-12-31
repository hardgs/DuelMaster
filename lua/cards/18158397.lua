-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18158397, "Natural Disaster", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 500 damage to your opponent each time a card(s) they control is destroyed and sent to the Graveyard by the effect of a \"Cloudian\" monster.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
