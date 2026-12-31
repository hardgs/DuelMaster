-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55312487, "Crusadia Vanguard", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you activate this card: You can also Tribute 1 \"Crusadia\" or \"World Legacy\" monster; if you did, Special Summon 1 \"Crusadia\" or \"World Legacy\" monster, with a different original name, from your Deck or GY. While you control a \"Crusadia\" Link Monster, your opponent's monsters can only target Lin",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "crusadia", "world legacy" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "crusadia", "world legacy" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
