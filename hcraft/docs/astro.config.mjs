// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

export default defineConfig({
	integrations: [
		starlight({
			title: 'HCraft',
			social: [{ icon: 'github', label: 'GitHub', href: 'https://github.com/humancloud/hcraft' }],
			sidebar: [
				{
					label: 'Getting Started',
					items: [
						{ label: 'Introduction', slug: 'index' },
						{ label: 'Installation', slug: 'installation' },
						{ label: 'Theming', slug: 'theme/theming' },
					],
				},
				{
					label: 'Components',
					items: [
						{ label: 'Button', slug: 'components/button' },
						{ label: 'Input', slug: 'components/input' },
						{ label: 'Badge', slug: 'components/badge' },
						{ label: 'Card', slug: 'components/card' },
						{ label: 'Alert', slug: 'components/alert' },
						{ label: 'Avatar', slug: 'components/avatar' },
						{ label: 'Checkbox', slug: 'components/checkbox' },
						{ label: 'Switch', slug: 'components/switch' },
						{ label: 'Select', slug: 'components/select' },
						{ label: 'Modal', slug: 'components/modal' },
						{ label: 'Toast', slug: 'components/toast' },
						{ label: 'Progress', slug: 'components/progress' },
						{ label: 'Tabs', slug: 'components/tabs' },
						{ label: 'Chip', slug: 'components/chip' },
						{ label: 'Skeleton', slug: 'components/skeleton' },
					],
				},
			],
		}),
	],
});
