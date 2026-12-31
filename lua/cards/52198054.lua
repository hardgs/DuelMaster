-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52198054, "Blaze Accelerator Reload", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card's name becomes \"Tri-Blaze Accelerator\" while in the Spell & Trap Zone. During either player's Main Phase: You can send 1 \"Volcanic\" card from your hand to the Graveyard, and if you do, draw 1 card. During either player's Main Phase: You can banish this card from your Graveyard; send 1 \"Vol",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "volcanic" } } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "volcanic" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
