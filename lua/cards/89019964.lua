-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89019964, "Unchained Soul of Disaster", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 300 ATK for each \"Unchained\" card in your GY. You can only use each of the following effects of \"Unchained Soul of Disaster\" once per turn.\n\u{25cf} You can target 1 face-up monster your opponent controls; immediately after this effect resolves, Link Summon 1 DARK Link Monster using only this card yo",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { attribute = "DARK", kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "grave", filter = { names = { "unchained", "unchained soul of disaster" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
