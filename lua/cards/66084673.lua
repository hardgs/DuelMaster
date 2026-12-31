-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66084673, "Brotherhood of the Fire Fist - Rhino", function(c)
  c:ignition{
    range = { "hand" },
    description = "If a \"Fire Fist\" monster you control attacks or is attacked, during damage calculation (in either player's turn): You can send 1 face-up \"Fire Formation\" Spell/Trap Card you control and 1 \"Fire Fist\" monster from your hand to the Graveyard once per battle; your attacking/attacked monster gains ATK e",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "fire formation", "fire fist" }, kind = "spelltrap", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
