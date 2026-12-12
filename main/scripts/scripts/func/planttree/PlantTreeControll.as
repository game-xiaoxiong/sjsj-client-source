package func.planttree
{
   import control.prompt.PromptWindowControl;
   import flash.geom.Point;
   import func.kingdom.KingdomModule;
   import func.rewardBubble.RewardBubbleControl;
   import net.protocol.planttree.PlantTreeSend;
   import ui.activity.PromptMsgCanCallBack;
   
   public class PlantTreeControll
   {
      
      private static var m_instance:PlantTreeControll;
      
      private var m_treePanel:PlantTreePanle;
      
      public function PlantTreeControll()
      {
         super();
      }
      
      public static function get instance() : PlantTreeControll
      {
         if(m_instance == null)
         {
            PlantTreeSend.requestPlantTreeData();
            m_instance = new PlantTreeControll();
         }
         return m_instance;
      }
      
      public function openTreePanel() : void
      {
         if(m_treePanel == null)
         {
            m_treePanel = new PlantTreePanle();
         }
         if(!m_treePanel.isPopUp)
         {
            PlantTreeSend.requestPlantTreeData();
            m_treePanel.show();
         }
      }
      
      public function isCityDiscover() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "你的城池被战鬼侵占了，请先收复城池再来领取神奇树吧！";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function updateTreePanel() : void
      {
         if(m_treePanel == null)
         {
            m_treePanel = new PlantTreePanle();
         }
         if(m_treePanel.isPopUp)
         {
            m_treePanel.onUpdateData();
         }
      }
      
      public function getTreeRetrue(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         _loc3_ = PlantTreeData.instance.getTreeReTrueTipByIndex(param1);
         _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",1);
         _loc2_.yesCallBack = enterBattle;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function enterBattle() : void
      {
         PlantTreeControll.instance.openTreePanel();
      }
      
      public function getTreeFruitRetrue(param1:int) : void
      {
         var _loc2_:int = 0;
         KingdomModule.getInstance().updateItemBtnsPanel();
         switch(param1 - 1)
         {
            case 0:
               RewardBubbleControl.getInstance().addBubble(5,3000,new Point(800,230),1);
               break;
            case 1:
               onShowGPTip();
               break;
            case 2:
               _loc2_ = PlantTreeData.instance.getOrbment();
               RewardBubbleControl.getInstance().addBubble(_loc2_,100,new Point(500,370),1);
         }
      }
      
      private function onShowGPTip() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = PlantTreeData.instance.getGpTip();
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
   }
}

