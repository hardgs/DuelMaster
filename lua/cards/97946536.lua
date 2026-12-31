-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97946536, "Zektrike Kou-ou", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as an \"Inzektor\" card.)\nSend 1 other \"Inzektor\" card from your hand or face-up field to the GY, then activate 1 of these effects; \u{25cf} Choose 1 \"Inzektor\" monster from your Deck and either Special Summon it, or equip it to 1 \"Inzektor\" monster you control.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
