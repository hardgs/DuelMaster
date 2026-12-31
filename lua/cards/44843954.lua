-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44843954, "Sweet Dreams, Nemleria", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Nemleria\" monster from your Deck to your hand, then, if you have a face-up \"Dreaming Nemleria\" in your Extra Deck, your opponent cannot activate cards or effects when a \"Nemleria\" monster(s) is Normal or Special Summoned this turn. You can place this card from your GY on the bottom of the Dec",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "dreaming nemleria" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
