-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13386503, "Ghost Knight of Jackal", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Special Summon an opponent's monster that is destroyed and sent to the Graveyard by this card as a result of battle to your side of the field in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
