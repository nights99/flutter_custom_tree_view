import 'package:flutter/material.dart';
import 'package:flutter_custom_tree_view/src/models/tree_node.dart';

class TreeViewController {
  final Map<String, ExpansibleController> nodeControllers = {};

  void registerController(TreeNode node, ExpansibleController controller) {
    nodeControllers[node.key] = controller;
  }

  void unregisterController(String nodeKey) {
    nodeControllers.remove(nodeKey);
  }

  void expandNode(String key) {
    final controller = _getControllerByKey(key);
    if (controller != null && _isControllerValid(controller)) {
      controller.expand();
    }
  }

  void collapseNode(String key) {
    final controller = _getControllerByKey(key);
    if (controller != null && _isControllerValid(controller)) {
      controller.collapse();
    }
  }

  void toggleNode(String key) {
    final controller = _getControllerByKey(key);
    if (controller != null && _isControllerValid(controller)) {
      if (controller.isExpanded) {
        controller.collapse();
      } else {
        controller.expand();
      }
    }
  }

  void collapseAllNodes() {
    for (final controller in nodeControllers.values) {
      if (_isControllerValid(controller)) {
        controller.collapse();
      }
    }
  }

  bool isNodeExpanded(String key) {
    final controller = _getControllerByKey(key);
    return controller != null && _isControllerValid(controller) && controller.isExpanded;
  }

  ExpansibleController? _getControllerByKey(String key) {
    return nodeControllers[key];
  }

  bool _isControllerValid(ExpansibleController controller) {
    try {
      return controller.isExpanded || !controller.isExpanded;
    } catch (e) {
      return false;
    }
  }

  void dispose() {
    nodeControllers.clear();
  }
}
