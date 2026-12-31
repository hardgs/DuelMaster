// GENERATED from 32138660.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(32138660, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card was Synchro Summoned using only Reptile monsters as material, it cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Reptile",
        kind: "monster",
      }, t, g);
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Once per Chain, when your opponent activates a monster effect, except during the Damage Step (Quick Effect): You can target 1 face-up monster your opponent controls; change its ATK to 0.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this Synchro Summoned card you control is sent to your GY by an opponent's card: You can add 1 Reptile monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Reptile",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Reptilianne Melusine" });
