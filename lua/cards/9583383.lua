-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9583383, "Gagaga Caesar", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 monster from your Graveyard that has a Level; the Levels of all face-up \"Gagaga\" monsters you currently control become the Level of that monster.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
