//
//  GraphWebView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 15/06/26.
//

class GraphCoordinator:
    NSObject,
    WKScriptMessageHandler {
    
    var hasLoadedGraph = false

    let onNodeClicked: (String) -> Void

    init(
        onNodeClicked: @escaping (String) -> Void
    ) {

        self.onNodeClicked = onNodeClicked
    }
    
    func userContentController(
        _ userContentController: WKUserContentController,
        didReceive message: WKScriptMessage
    ) {

        if let nodeID =
            message.body as? String {

            onNodeClicked(
                nodeID
            )
        }
    }
}

import SwiftUI
import WebKit

struct GraphWebView: UIViewRepresentable {
    
    let graphData: GraphData

    let selectedNodeID: String?

    let top5NodeIDs: [String]

    let onNodeClicked: (String) -> Void
    
    func makeCoordinator()
    -> GraphCoordinator {
        
        GraphCoordinator(
            onNodeClicked: onNodeClicked
        )
    }
    
    func makeUIView(
        context: Context
    ) -> WKWebView {
        
        let config =
        WKWebViewConfiguration()
        
        config.userContentController
            .add(
                context.coordinator,
                name: "nodeClicked"
            )
        
        let webView =
        WKWebView(
            frame: .zero,
            configuration: config
        )
        
        
        return webView
    }
    
    func updateUIView(
        _ webView: WKWebView,
        context: Context
    ) {
        print(
            "UPDATE UIView",
            selectedNodeID ?? "nil"
        )
        
        let nodesJSON =
        graphData.nodes.map {
            
                """
                {
                    id: "\($0.id)",
                    name: "\($0.name)",
                    gender: "\($0.gender)"
                }
                """
        }
        .joined(separator: ",")
        
        let edgesJSON =
        graphData.edges.map {
            
                """
                {
                    source: "\($0.source)",
                    target: "\($0.target)",
                    weight: \($0.weight)
                }
                """
        }
        .joined(separator: ",")
        
        let html = """
        
        <!DOCTYPE html>
        
        <html>
        
        <head>
        
        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">
        
        <script src="https://d3js.org/d3.v7.min.js"></script>
        
        <style>
        
        html, body {
        
            margin: 0;
            padding: 0;
        
            width: 100%;
            height: 100%;
        
            overflow: hidden;
        
            background: #f8f9fa;
        }
        
        svg {
        
            width: 100%;
            height: 100%;
        }
        
        </style>
        
        </head>
        
        <body>
        
        <svg></svg>
        
        <script>
        
        const nodes = [
            \(nodesJSON)
        ];
        
        const links = [
            \(edgesJSON)
        ];
        
        const width = window.innerWidth;
        const height = window.innerHeight;
        
        const svg = d3
            .select("svg");
        
        const zoomLayer =
            svg.append("g");
        
        svg.call(
        
            d3.zoom()
                .scaleExtent([0.5, 5])
                .on("zoom", (event) => {
        
                    zoomLayer.attr(
                        "transform",
                        event.transform
                    );
                })
        );
        
        const simulation =
            d3.forceSimulation(nodes)
        
                .force(
                    "link",
                    d3.forceLink(links)
                        .id(d => d.id)
                        .distance(120)
                )
        
                .force(
                    "charge",
                    d3.forceManyBody()
                        .strength(-350)
                )
        
                .force(
                    "center",
                    d3.forceCenter(
                        width / 2,
                        height / 2
                    )
                );
        
        const link =
            zoomLayer
                .append("g")
                .selectAll("line")
                .data(links)
                .enter()
                .append("line")
                .attr(
                    "stroke",
                    "#A0A0A0"
                )
                .attr(
                    "stroke-width",
                    1.5
                )
                .attr(
                    "opacity",
                    0.3
                );
        
        const node =
            zoomLayer
                .append("g")
                .selectAll("circle")
                .data(nodes)
                .enter()
                .append("circle")
        
                .attr("r", 12)
        
                .attr(
                    "fill",
                    d =>
                        d.gender === "Female"
                        ? "#FF69B4"
                        : "#4169E1"
                )
        
                .call(
        
                    d3.drag()
        
                        .on(
                            "start",
                            dragstarted
                        )
        
                        .on(
                            "drag",
                            dragged
                        )
        
                        .on(
                            "end",
                            dragended
                        )
                )
        
                .on(
                    "click",
                    (event, d) => {
        
                        window.webkit
                            .messageHandlers
                            .nodeClicked
                            .postMessage(
                                d.id
                            );
                    }
                );
        
        const labels =
            zoomLayer
                .append("g")
                .selectAll("text")
                .data(nodes)
                .enter()
                .append("text")
        
                .text(d => d.name)
        
                .attr(
                    "font-size",
                    "10px"
                )
        
                .attr(
                    "text-anchor",
                    "middle"
                );
        
        let selectedNode = null;
        let top5Nodes = [];
        
        simulation.on(
            "tick",
            () => {
        
                link
        
                    .attr(
                        "x1",
                        d => d.source.x
                    )
        
                    .attr(
                        "y1",
                        d => d.source.y
                    )
        
                    .attr(
                        "x2",
                        d => d.target.x
                    )
        
                    .attr(
                        "y2",
                        d => d.target.y
                    );
        
                node
        
                    .attr(
                        "cx",
                        d => d.x
                    )
        
                    .attr(
                        "cy",
                        d => d.y
                    );
        
                labels
        
                    .attr(
                        "x",
                        d => d.x
                    )
        
                    .attr(
                        "y",
                        d => d.y + 25
                    );
            }
        );
        
        function dragstarted(
            event,
            d
        ) {
        
            if (!event.active)
                simulation.alphaTarget(0.3).restart();
        
            d.fx = d.x;
            d.fy = d.y;
        }
        
        function dragged(
            event,
            d
        ) {
        
            d.fx = event.x;
            d.fy = event.y;
        }
        
        function dragended(
            event,
            d
        ) {
        
            if (!event.active)
                simulation.alphaTarget(0);
        
            d.fx = null;
            d.fy = null;
        }
        
        function highlightGraph(
            selectedID,
            top5IDs
        ) {
        
            selectedNode = selectedID;
            top5Nodes = top5IDs;
        
            node.attr(
                "fill",
                d => {
        
                    if (
                        d.id === selectedNode
                    ) {
        
                        return "#FF6B6B";
                    }
        
                    if (
                        top5Nodes.includes(
                            d.id
                        )
                    ) {
        
                        return "#FFC107";
                    }
        
                    return d.gender === "Female"
                        ? "#FF69B4"
                        : "#4169E1";
                }
            );
        
            link
        
                .attr(
                    "stroke",
                    d => {
        
                        const sourceID =
                            d.source.id;
        
                        const targetID =
                            d.target.id;
        
                        const isTop5Edge =
        
                            (
                                sourceID === selectedNode
                                &&
                                top5Nodes.includes(
                                    targetID
                                )
                            )
        
                            ||
        
                            (
                                targetID === selectedNode
                                &&
                                top5Nodes.includes(
                                    sourceID
                                )
                            );
        
                        return isTop5Edge
                            ? "#2CA02C"
                            : "#A0A0A0";
                    }
                )
        
                .attr(
                    "stroke-width",
                    d => {
        
                        const sourceID =
                            d.source.id;
        
                        const targetID =
                            d.target.id;
        
                        const isTop5Edge =
        
                            (
                                sourceID === selectedNode
                                &&
                                top5Nodes.includes(
                                    targetID
                                )
                            )
        
                            ||
        
                            (
                                targetID === selectedNode
                                &&
                                top5Nodes.includes(
                                    sourceID
                                )
                            );
        
                        return isTop5Edge
                            ? 4
                            : 1.5;
                    }
                )
        
                .attr(
                    "opacity",
                    d => {
        
                        const sourceID =
                            d.source.id;
        
                        const targetID =
                            d.target.id;
        
                        const isTop5Edge =
        
                            (
                                sourceID === selectedNode
                                &&
                                top5Nodes.includes(
                                    targetID
                                )
                            )
        
                            ||
        
                            (
                                targetID === selectedNode
                                &&
                                top5Nodes.includes(
                                    sourceID
                                )
                            );
        
                        return isTop5Edge
                            ? 1
                            : 0.3;
                    }
                );
        }
        
        window.highlightGraph =
            highlightGraph;
        
        </script>
        
        </body>
        
        </html>
        
        """
        
        if selectedNodeID == nil {

            webView.loadHTMLString(
                html,
                baseURL: nil
            )

        } else {

            let top5JSON =
                top5NodeIDs
                    .map {
                        "\"\($0)\""
                    }
                    .joined(separator: ",")

            let js = """

            highlightGraph(
                "\(selectedNodeID!)",
                [\(top5JSON)]
            );

            """

            webView.evaluateJavaScript(
                js
            )
        }
    }
}
