import { createFileRoute } from '@tanstack/react-router';
import { TrialPage } from '#web/features/trial/trial-page.tsx';
import { guard } from '#web/lib/session.ts';

// Own screen, reached by its address only: no menu item.
export const Route = createFileRoute('/_app/proef')({ beforeLoad: guard('app.use'), component: TrialPage });
