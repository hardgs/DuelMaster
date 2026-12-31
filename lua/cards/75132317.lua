-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75132317, "Brotherhood of the Fire Fist - Snake", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a \"Fire Formation\" Spell/Trap Card(s) is sent to your Graveyard (except during the Damage Step): You can Set 1 \"Fire Formation\" Trap Card directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control no other monsters: You can send 2 face-up \"Fire Formation\" Spell/Trap Cards you control to the Graveyard; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 2, filter = { names = { "fire formation" }, kind = "spelltrap", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
