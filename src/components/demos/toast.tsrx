import { createToaster, Toaster, Toast } from '@celados/ripple-ark/toast';
import { Portal } from 'ripple';
import {
	LuX,
	LuInfo,
	LuCheck,
	LuTriangleAlert,
	LuCircleAlert,
	LuLoader,
} from '../../lib/lucide-icons.tsrx';

const toaster = createToaster({
	overlap: true,
	placement: 'bottom-end',
	offsets: '24px',
	gap: 24,
});

export function ToastGroup() @{
	<>
		<Portal target={document.body}>
			<Toaster id="toast-group" {toaster} render={() => <ToastItem />} />
		</Portal>

		<div data-scope="toast" data-part="trigger-group">
			<button
				data-scope="toast"
				data-part="trigger"
				data-type="info"
				onClick={() => {
					toaster.create({
						title: 'New message received',
						description: 'You have a new notification in your inbox.',
						type: 'info',
					});
				}}
			>
				<LuInfo size={16} />
				Info
			</button>

			<button
				data-scope="toast"
				data-part="trigger"
				data-type="success"
				onClick={() => {
					toaster.create({
						title: 'Success!',
						description: 'Your changes have been saved successfully.',
						type: 'success',
					});
				}}
			>
				<LuCheck size={16} />
				Success
			</button>

			<button
				data-scope="toast"
				data-part="trigger"
				data-type="warning"
				onClick={() => {
					toaster.create({
						title: 'Warning',
						description: 'Please review your input before proceeding.',
						type: 'warning',
					});
				}}
			>
				<LuTriangleAlert size={16} />
				Warning
			</button>

			<button
				data-scope="toast"
				data-part="trigger"
				data-type="error"
				onClick={() => {
					toaster.create({
						title: 'Error occurred',
						description: 'Unable to complete the request. Please try again.',
						type: 'error',
					});
				}}
			>
				<LuCircleAlert size={16} />
				Error
			</button>

			<button
				data-scope="toast"
				data-part="trigger"
				data-type="loading"
				onClick={() => {
					toaster.create({
						title: 'Processing...',
						description: 'Please wait while we process your request.',
						type: 'loading',
					});
				}}
			>
				<LuLoader size={16} />
				Loading
			</button>
		</div>
	</>
}

function ToastItem() {
	return <Toast.Root>
		<Toast.Context
			render={(api) => <>
				<div data-scope="toast" data-part="content">
					<div data-scope="toast" data-part="icon">
						@if (api.type === 'success') {
							<LuCheck size={20} />
						}
						else
						@if (api.type === 'warning') {
							<LuTriangleAlert size={20} />
						}
						else
						@if (api.type === 'error') {
							<LuCircleAlert size={20} />
						}
						else
						@if (api.type === 'loading') {
							<LuLoader size={20} />
						} @else {
							<LuInfo size={20} />
						}
					</div>

					<div data-scope="toast" data-part="text">
						<Toast.Title>{api.title}</Toast.Title>
						@if (api.description) {
							<Toast.Description>{api.description}</Toast.Description>
						}
					</div>
				</div>

				<Toast.CloseTrigger>
					<LuX size={16} />
				</Toast.CloseTrigger>
			</>}
		/>
	</Toast.Root>;
}
