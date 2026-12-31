-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79324191, "Ninjitsu Art Notebook", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Ninja\" monster from your hand to the GY; Set 1 \"Ninjitsu Art\" Spell/Trap directly from your Deck, except \"Ninjitsu Art Notebook\".",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "ninja" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ninjitsu art" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
