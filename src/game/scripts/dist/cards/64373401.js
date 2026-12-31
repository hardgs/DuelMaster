// GENERATED from 64373401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(64373401, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If you have no Spell/Trap Cards in your Graveyard, you can Special Summon this card (from your hand).",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is Tributed for the Tribute Summon of a \"Superheavy Samurai\" monster and sent to the Graveyard, and you have no Spell/Trap Cards in your Graveyard: You can Special Summon this card.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.reason === "tribute") : $0)) ? (g.freeMonsterZones(g.player) > 0) : $1);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "grave",
          filter: {
            names: ["superheavy samurai"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Superheavy Samurai Trumpeter" });
