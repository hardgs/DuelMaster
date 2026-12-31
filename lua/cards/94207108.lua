-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94207108, "Marincess Wonder Heart", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per battle, during damage calculation, if this card battles a monster (Quick Effect): You can Special Summon 1 of your \"Marincess\" Monster Cards equipped to this card, also this card cannot be destroyed by that battle, and you take no battle damage from that battle.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "marincess" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can Special Summon 1 Link-3 or lower \"Marincess\" monster from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "marincess" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
