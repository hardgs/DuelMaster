-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21558682, "Jam Defender", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack on a monster you control: You can target 1 \"Revival Jam\" you control; switch the attack target to that target.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "revival jam" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
