import unittest

from app.providers import ProviderNotConfigured, create_provider


class ProviderTests(unittest.TestCase):
    def test_no_fake_fallback(self):
        for name in ("none", "unknown"):
            with self.assertRaises(ProviderNotConfigured):
                create_provider(name)
