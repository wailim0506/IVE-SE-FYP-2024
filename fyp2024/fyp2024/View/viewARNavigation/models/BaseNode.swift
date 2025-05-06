//
//  BaseNode.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import SceneKit
import UIKit
import ARKit
import CoreLocation

class BaseNode: SCNNode {
    
    let title: String
    var anchor: ARAnchor?
    var location: CLLocation!
    
    init(title: String, location: CLLocation) {
        self.title = title
        super.init()
        let billboardConstraint = SCNBillboardConstraint()
        billboardConstraint.freeAxes = SCNBillboardAxis.Y
        constraints = [billboardConstraint]
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func createSphereNode(with radius: CGFloat, color: UIColor) -> SCNNode {
        let geometry = SCNSphere(radius: radius)
        geometry.firstMaterial?.diffuse.contents = color
        let sphereNode = SCNNode(geometry: geometry)
        return sphereNode
    }
    
    func addSphere(with radius: CGFloat, and color: UIColor) {
        let sphereNode = createSphereNode(with: radius, color: color)
        addChildNode(sphereNode)
    }
    
    func addArrow(with size: CGFloat, and color: UIColor, pointingTo direction: SCNVector3? = nil) {
        // Create the arrow as a 2D image
        let arrowImage = drawArrowImage(with: color, size: CGSize(width: 100, height: 200))
        
        // Create a plane to show the arrow image
        let plane = SCNPlane(width: size, height: size * 2)
        plane.firstMaterial?.diffuse.contents = arrowImage
        plane.firstMaterial?.isDoubleSided = true
        plane.firstMaterial?.transparencyMode = .rgbZero
        
        // Create a node with the plane geometry
        let arrowNode = SCNNode(geometry: plane)
        
        // Default rotation to face forward
        arrowNode.eulerAngles = SCNVector3(Float.pi/2, 0, 0)
        
        // If a direction is provided, orient the arrow accordingly
        if let direction = direction {
            // Temporarily remove billboard constraint to apply orientation
            let savedConstraints = self.constraints
            self.constraints = []
            
            // Calculate rotation to point in the given direction
            let horizontalDirection = SCNVector3(direction.x, 0, direction.z)
            let angle = atan2(horizontalDirection.x, horizontalDirection.z)
            
            // Apply rotation to the entire node
            self.eulerAngles.y = angle
            
            // Restore billboard constraint after orientation
            self.constraints = savedConstraints
        }
        
        // Add the arrow node as a child
        addChildNode(arrowNode)
    }
    
    func addBalloonMarker(with size: CGFloat, and color: UIColor) {
        // Create a balloon using SCNSphere and SCNCylinder
        let sphere = SCNSphere(radius: size)
        sphere.firstMaterial?.diffuse.contents = color
        let balloonNode = SCNNode(geometry: sphere)
        balloonNode.position = SCNVector3(0, size * 1.2, 0)
        
        // Create a thin cylinder for the string
        let string = SCNCylinder(radius: size * 0.03, height: size * 1.5)
        string.firstMaterial?.diffuse.contents = UIColor.lightGray
        let stringNode = SCNNode(geometry: string)
        stringNode.position = SCNVector3(0, -size * 0.5, 0)
        
        // Create a small sphere for the bottom of the balloon
        let bottom = SCNSphere(radius: size * 0.15)
        bottom.firstMaterial?.diffuse.contents = color
        let bottomNode = SCNNode(geometry: bottom)
        bottomNode.position = SCNVector3(0, -size * 0.8, 0)
        
        // Add all parts to the node
        addChildNode(balloonNode)
        addChildNode(stringNode)
        addChildNode(bottomNode)
    }
    
    func addArrowNode(with size: CGFloat, and color: UIColor, and text: String, pointingTo direction: SCNVector3? = nil) {
        addArrow(with: size, and: color, pointingTo: direction)
        
        // Add text label
        let newText = SCNText(string: title, extrusionDepth: 0.05)
        newText.font = UIFont(name: "AvenirNext-Medium", size: 0.5)
        newText.firstMaterial?.diffuse.contents = UIColor.systemBrown
        let textNode = SCNNode(geometry: newText)
        textNode.scale = SCNVector3(0.5, 0.5, 0.5)
        
        // Position the text to appear above the arrow
        let (min, max) = textNode.boundingBox
        textNode.pivot = SCNMatrix4MakeTranslation((max.x - min.x)/2 + min.x, min.y, min.z)
        textNode.position = SCNVector3(0, size * 2.2, 0)
        
        addChildNode(textNode)
    }
    
    func addBalloonMarkerNode(with size: CGFloat, and color: UIColor, and text: String) {
        addBalloonMarker(with: size, and: color)
        
        // Add text label
        let newText = SCNText(string: title, extrusionDepth: 0.05)
        newText.font = UIFont(name: "AvenirNext-Bold", size: 0.6)
        newText.firstMaterial?.diffuse.contents = UIColor.white
        let textNode = SCNNode(geometry: newText)
        textNode.scale = SCNVector3(0.5, 0.5, 0.5)
        
        // Position the text to appear beside the balloon
        let (min, max) = textNode.boundingBox
        textNode.pivot = SCNMatrix4MakeTranslation((max.x - min.x)/2 + min.x, min.y, min.z)
        textNode.position = SCNVector3(size * 1.5, size * 1.2, 0)
        
        addChildNode(textNode)
    }
    
    func addNode(with radius: CGFloat, and color: UIColor, and text: String) {
        let sphereNode = createSphereNode(with: radius, color: color)
        let newText = SCNText(string: title, extrusionDepth: 0.05)
        newText.font = UIFont (name: "AvenirNext-Medium", size: 0.5)
        newText.firstMaterial?.diffuse.contents = UIColor.systemBrown
        let _textNode = SCNNode(geometry: newText)
        let annotationNode = SCNNode()
        annotationNode.addChildNode(_textNode)
        annotationNode.position = sphereNode.position
        addChildNode(sphereNode)
        addChildNode(annotationNode)
    }
    
    private func drawArrowImage(with color: UIColor, size: CGSize) -> UIImage {
        // Create an image context
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        defer { UIGraphicsEndImageContext() }
        
        // Create the arrow path
        let path = UIBezierPath()
        let width = size.width
        let height = size.height
        
        // Start from top center
        path.move(to: CGPoint(x: width/2, y: 0))
        // Right wing
        path.addLine(to: CGPoint(x: width * 0.8, y: height * 0.3))
        // Right inner
        path.addLine(to: CGPoint(x: width * 0.6, y: height * 0.3))
        // Bottom right
        path.addLine(to: CGPoint(x: width * 0.6, y: height))
        // Bottom left
        path.addLine(to: CGPoint(x: width * 0.4, y: height))
        // Left inner
        path.addLine(to: CGPoint(x: width * 0.4, y: height * 0.3))
        // Left wing
        path.addLine(to: CGPoint(x: width * 0.2, y: height * 0.3))
        // Back to top
        path.close()
        
        // Fill with the specified color
        color.setFill()
        path.fill()
        
        // Create and return the image
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else {
            return UIImage()
        }
        return image
    }
}

