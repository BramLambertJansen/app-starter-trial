import { copy } from '#web/copy/ui.ts';
import { PageHeader } from '#web/ui/index.ts';

// Own screen of this app: it proves that a kit update leaves it alone.
export function TrialPage() {
  return <PageHeader title={copy.trial.title} />;
}
