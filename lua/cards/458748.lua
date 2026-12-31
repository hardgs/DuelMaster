-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(458748, "The Book of the Law", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 \"Invoked\" monster; Special Summon 1 \"Invoked\" monster from your Extra Deck with a different original Attribute from that monster's. (This Special Summon is treated as a Fusion Summon.) You can only activate 1 \"The Book of the Law\" per turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "invoked" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "invoked" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
