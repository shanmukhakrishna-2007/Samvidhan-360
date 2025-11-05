// Minimal shims to satisfy TypeScript when dependencies aren't installed.
// These provide very small, permissive declarations so the compiler
// can type-check files that import React, the JSX runtime, or lucide icons.

declare module 'react' {
  const React: any;
  export default React;
  export function useState<S = any>(initialState: S | (() => S)):
    [S, (value: S | ((prev: S) => S)) => void];
  export const useEffect: any;
  export const useRef: any;
  export const useContext: any;
  export const createContext: any;
  export type ComponentType<P = any> = any;
  export type FunctionComponent<P = any> = any;
  export type SVGProps<T = any> = any;
}

declare module 'react/jsx-runtime' {
  export function jsx(type: any, props: any, key?: any): any;
  export function jsxs(type: any, props: any, key?: any): any;
  export const Fragment: any;
}

// Provide a permissive JSX namespace so intrinsic elements are allowed.
declare namespace JSX {
  interface IntrinsicElements {
    [elemName: string]: any;
  }
  interface ElementClass { }
  interface ElementAttributesProperty { props: any; }
  interface ElementChildrenAttribute { children: any; }
  type Element = any;
}

// Minimal declarations for lucide-react icons used in the project.
declare module 'lucide-react' {
  export const BookOpen: any;
  export const Scale: any;
  export const Users: any;
  export const Award: any;
  export const User: any;
  export const Shield: any;
  export const Gavel: any;
  export const BookText: any;
  export const CheckCircle: any;
  export const ChevronRight: any;
  export const Clock: any;
  export const Target: any;
  export const MessageCircle: any;
  export const LogIn: any;
  export const LogOut: any;
  export const UserPlus: any;
  const _default: any;
  export default _default;
}

// Minimal shim for react-dom/client used in the project
declare module 'react-dom/client' {
  export function createRoot(container: any): { render(element: any): void };
}
