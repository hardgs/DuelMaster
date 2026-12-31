-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86520461, "Fossil Warrior Skull Bone", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; add 1 \"Time Stream\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "time stream" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
