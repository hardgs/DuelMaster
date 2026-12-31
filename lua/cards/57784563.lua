-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57784563, "Dark Blade the Captain of the Evil World", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 DARK monster from your Graveyard to target 1 Level 4 or lower LIGHT monster your opponent controls; equip it to this card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { attribute = "LIGHT", kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
