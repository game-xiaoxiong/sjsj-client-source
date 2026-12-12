package func.kingdom.childFunc
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.kingdom.other.OtherKingdomData;
   import func.planttree.PlantTreeControll;
   import func.planttree.PlantTreeData;
   import net.protocol.planttree.PlantTreeSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.myInterface.AbsChildFunction;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class PlantTreeItem extends AbsChildFunction
   {
      
      private var m_iIndex:int;
      
      private var m_mcTree:MovieClip;
      
      private var m_curData:OtherKingdomData;
      
      private var m_txtTime:F_label;
      
      private var m_mcTip:MovieClip;
      
      private var m_mcFrame:MovieClip;
      
      public function PlantTreeItem(param1:int)
      {
         super();
         m_iIndex = param1;
      }
      
      override public function get resourceArr() : Array
      {
         return ["KingdomStuff"];
      }
      
      override public function update(param1:Object) : void
      {
         if(DateManage.getInstance().checkPassDayByStr("2023/4/29 23:00:00",0))
         {
            m_mcTree.visible = false;
            return;
         }
         m_curData = param1 as OtherKingdomData;
         if(m_curData.playerData.id == GameData.me.id)
         {
            m_mcTree.visible = PlantTreeData.instance.isShowTree(true,m_iIndex);
         }
         else
         {
            m_mcTree.visible = PlantTreeData.instance.isShowTree(false,m_iIndex);
         }
         updateItem();
      }
      
      override public function createChildren(param1:DisplayObjectContainer) : void
      {
         var _loc2_:String = PlantTreeData.instance.getTreeUINameByIndex(m_iIndex);
         m_mcTree = Global.g_ResourcesManager.getResForDisObj(_loc2_) as MovieClip;
         switch(m_iIndex - 1)
         {
            case 0:
               m_mcTree.x = 745;
               m_mcTree.y = 180;
               break;
            case 1:
               m_mcTree.x = 580;
               m_mcTree.y = 255;
               break;
            case 2:
               m_mcTree.x = 445;
               m_mcTree.y = 340;
         }
         (param1 as MovieClip).addChild(m_mcTree);
         m_mcTree.buttonMode = true;
         m_mcTree.addEventListener("click",onItemClick);
         m_txtTime = new F_label(m_mcTree["fla_txtTime"]);
         m_mcTip = m_mcTree["fla_mcTip"];
         if(DateManage.getInstance().checkPassDayByStr("2023/4/29 23:00:00",0))
         {
            m_mcTree.visible = false;
            return;
         }
         updateItem();
      }
      
      private function onItemClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_curData.playerData.id == GameData.me.id)
         {
            onGetFruit();
         }
         else
         {
            _loc3_ = PlantTreeData.instance.getBtnTipByIndex(m_iIndex);
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",1);
            _loc2_.yesLabel = "马上就去";
            _loc2_.yesCallBack = enterBattle;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function enterBattle() : void
      {
         PlantTreeControll.instance.openTreePanel();
      }
      
      private function onGetFruit() : void
      {
         if(PlantTreeData.instance.TreeIsGetFruit(m_iIndex))
         {
            PromptControl.getInstance().autoDestroyText("你已经领取了奖励，明天再来哦");
            return;
         }
         PlantTreeSend.requestGetTreeFruit(m_iIndex);
      }
      
      private function updateItem() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         if(m_mcTip == null)
         {
            return;
         }
         if(m_curData == null)
         {
            return;
         }
         if(m_curData.playerData.id == GameData.me.id)
         {
            m_txtTime.text = PlantTreeData.instance.getTreeLeftTime(m_iIndex);
            m_mcTip.visible = !PlantTreeData.instance.TreeIsGetFruit(m_iIndex);
            _loc1_ = PlantTreeData.instance.getRewardItemId(m_iIndex);
            _loc2_ = GameData.g_propList.getProp(_loc1_);
         }
         else
         {
            m_txtTime.visible = false;
            m_mcTip.visible = false;
         }
      }
   }
}

