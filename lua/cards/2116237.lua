-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2116237, "Loka Samsara", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 face-up \"Visas Starfrost\" from your Monster Zone (until the End Phase); Special Summon 1 \"Heart\" monster with 3000 ATK from your Extra Deck, ignoring its Summoning conditions, but it can only activate its effects once while face-up on the field, also banish it face-down during the End Phase",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "heart" }, kind = "monster", atk = 3000 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } }, faceDown = true })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
