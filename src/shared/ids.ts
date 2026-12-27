import type { z } from 'zod';
import { brandedId } from '#core/shared/ids.ts';

// Branded IDs of the app (framework §4): the column is in db/ids.json; pnpm db:generate puts $type<…>() in
// src/api/db/schema.ts.
// File storage (spec bestandsopslag, part B): public.files.id.
export const FileId = brandedId('FileId');
export type FileId = z.infer<typeof FileId>;
// Labels of the trial screen: public.trial_labels.id.
export const TrialLabelId = brandedId('TrialLabelId');
export type TrialLabelId = z.infer<typeof TrialLabelId>;
