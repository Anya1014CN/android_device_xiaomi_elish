void _ZN7android18BnProducerListener16onBufferDetachedEi(int slot) {
    (void)slot;
}

// The legacy BnProducerListener default callback did not use the discarded slots.
void _ZN7android18BnProducerListener18onBuffersDiscardedERKNSt3__16vectorIiNS1_9allocatorIiEEEE(
        void* listener, const void* discarded_slots) {
    (void)listener;
    (void)discarded_slots;
}
