-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27923575, "Boo-Boo Game", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Set card in its owner's control is destroyed by your opponent's card effect and sent to the GY: You can target up to 2 Normal Traps in your GY, except \"Boo-Boo Game\"; Set them to your field. They can be activated this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "me", filter = { names = { "boo-boo game" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
