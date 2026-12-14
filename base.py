from abc import ABC, abstractmethod
from collections.abc import AsyncIterator, Sequence
from dataclasses import dataclass
from typing import Literal


@dataclass(frozen=True)
class ChatMessage:
    role: Literal["user", "assistant", "system"]
    content: str


class ProviderNotConfigured(RuntimeError):
    pass


class AIProvider(ABC):
    @abstractmethod
    def stream_reply(self, messages: Sequence[ChatMessage]) -> AsyncIterator[str]:
        """Yield the reply in text chunks."""
