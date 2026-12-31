-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94661166, "Incoming Machine!", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 monster that mentions \"Max Metalmorph\" or 1 \"Metalmorph\" Trap from your Deck or GY to your hand. If you control a \"Metalmorph\" Trap: You can banish this card from your GY, then target 1 Defense Position monster your opponent controls; change it to face-up Attack Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
