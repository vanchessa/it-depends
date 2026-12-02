import { Authenticated, Refine } from "@refinedev/core";
import { RefineKbar, RefineKbarProvider } from "@refinedev/kbar";
import { BrowserRouter, Navigate, Route, Routes, Outlet } from "react-router";
import routerProvider, {
  UnsavedChangesNotifier,
  DocumentTitleHandler,
} from "@refinedev/react-router";
import { ErrorComponent } from "./components/refine-ui/layout/error-component";
import { Layout } from "./components/refine-ui/layout/layout";
import { useNotificationProvider } from "./components/refine-ui/notification/use-notification-provider";
import { Toaster } from "./components/refine-ui/notification/toaster";
import { ThemeProvider } from "./components/refine-ui/theme/theme-provider";
import { dataProvider } from "./providers/data";
import { authProvider } from "./providers/auth";
import { sections } from "./sections";
import { SectionPage } from "./pages/section-page";
import { LoginPage } from "./pages/login-page";
import "./App.css";

function App() {
  return (
    <BrowserRouter>
      <RefineKbarProvider>
        <ThemeProvider>
          <Refine
            notificationProvider={useNotificationProvider()}
            routerProvider={routerProvider}
            dataProvider={dataProvider}
            authProvider={authProvider}
            resources={[
              ...sections.map((section) => ({
                name: section.name,
                list: section.path,
                meta: { label: section.label },
              })),
            ]}
            options={{
              syncWithLocation: true,
              warnWhenUnsavedChanges: true,
              disableTelemetry: true,
              title: { text: "It Depends" },
            }}
          >
            <Routes>
              <Route path="/login" element={<LoginPage />} />
              <Route
                element={
                  <Authenticated
                    key="admin"
                    redirectOnFail="/login"
                    appendCurrentPathToQuery
                    loading={<SessionGate />}
                  >
                    <Layout>
                      <Outlet />
                    </Layout>
                  </Authenticated>
                }
              >
                <Route index element={<Navigate to="/users" replace />} />
                {sections.map((section) => (
                  <Route
                    key={section.name}
                    path={section.path}
                    element={<SectionPage name={section.name} />}
                  />
                ))}
                <Route path="*" element={<ErrorComponent />} />
              </Route>
            </Routes>
            <Toaster />
            <RefineKbar />
            <UnsavedChangesNotifier />
            <DocumentTitleHandler
              handler={({ resource }) => {
                const label = resource?.meta?.label;
                return typeof label === "string" && label.trim()
                  ? `${label} · It Depends`
                  : "It Depends Admin";
              }}
            />
          </Refine>
        </ThemeProvider>
      </RefineKbarProvider>
    </BrowserRouter>
  );
}

function SessionGate() {
  return (
    <div className="flex min-h-svh items-center justify-center bg-background text-sm text-muted-foreground">
      Checking session…
    </div>
  );
}

export default App;
