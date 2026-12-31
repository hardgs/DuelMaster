-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84133008, "Monster Eye", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can pay 1000 Life Points; add 1 \"Polymerization\" from your Graveyard to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
