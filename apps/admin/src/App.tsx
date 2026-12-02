import { Refine } from "@refinedev/core";
import { RefineKbar, RefineKbarProvider } from "@refinedev/kbar";
import { BrowserRouter, Route, Routes, Outlet } from "react-router";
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
import { sections } from "./sections";
import { HomePage, SectionPage } from "./pages/section-page";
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
            resources={[
              {
                name: "home",
                list: "/",
                meta: { label: "Overview" },
              },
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
              <Route
                element={
                  <Layout>
                    <Outlet />
                  </Layout>
                }
              >
                <Route index element={<HomePage />} />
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
                return typeof label === "string"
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

export default App;
