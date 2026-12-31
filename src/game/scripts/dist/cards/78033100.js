// GENERATED from 78033100.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(78033100, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When this card destroys an opponent's monster by battle and sends it to the Graveyard: Special Summon 1 Dragon-Type Normal Monster from your hand, Deck, or Graveyard, and make its ATK and DEF 0.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            race: "Dragon",
            kind: "monster",
            isNormal: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "sent_to_grave",
    mandatory: true,
    description: "When this card is Tributed: Special Summon 1 \"Hieratic\" Normal Monster from your hand, Deck or Graveyard.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (g.event.reason === "tribute") : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["hieratic"],
            kind: "monster",
            isNormal: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Hieratic Dragon of Gebeb" });
