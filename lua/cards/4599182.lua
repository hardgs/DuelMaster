-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4599182, "This Creepy Little Punk", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as an \"Infernity\" card.)\nSpecial Summon 1 of your \"Infernity\" monsters that is banished, or in your hand or GY. If a face-up \"Infernity\" monster(s) you control is destroyed by battle, or leaves the field because of an opponent's card effect, while this card is in your GY",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished", "hand" }, filter = { names = { "infernity" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
