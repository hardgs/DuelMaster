-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78579058, "Levia-Dragoon - Daedalus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    description = "If this card is Link Summoned: You can Special Summon 1 monster that mentions \"Atlantis, City of the Sea Dragon\" from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "atlantis, city of the sea dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During the Main Phase (Quick Effect): You can send 1 face-up \"Umi\" you control to the GY; discard your opponent's entire hand, and if you do, they draw the same number of cards.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "umi" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
