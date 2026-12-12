package func.childrensday.river
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.childrensday.ChildrensDayData;
   import func.childrensday.ChildrensDayModule;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.ColorTool;
   
   public class PutZongziPanel extends F_window
   {
      
      public static const CHOICE_COUNT:int = 4;
      
      private var m_textDescribe:F_label;
      
      private var m_mcRewardVec:Vector.<F_absGrid>;
      
      private var m_index:int;
      
      public function PutZongziPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["ChildrensDayPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         this.x = 355;
         this.y = 144;
         if(!m_loadCompleted)
         {
            return;
         }
         refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_PutZongzi_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_textDescribe = new F_label(m_mainView["fla_textDescribe"] as TextField);
         m_mcRewardVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_mcRewardVec.push(new F_absGrid(_loc1_,m_mainView["fla_mcReward" + (_loc1_ + 1)] as MovieClip));
            this.m_mcRewardVec[_loc1_].addEventListener("click",onClickZongzi);
            _loc1_++;
         }
      }
      
      private function onClickZongzi(param1:MouseEvent) : void
      {
         var _loc3_:int = int((param1.target as F_absGrid).gridID);
         var _loc2_:int = DataBackpackControl.getInstance().getCountBySubType(ChildrensDayData.zongziArr[_loc3_]);
         if(_loc2_ > 0)
         {
            ChildrensDayModule.getInstance().requestPutZongzi(this.m_index,ChildrensDayData.zongziArr[_loc3_]);
            this.windowClose();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你没有这种粽子，挑战大战饕餮或者激流冲浪可获得");
         }
      }
      
      public function setIndex(param1:int) : void
      {
         this.m_index = param1;
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = GameData.g_propList.getProp(ChildrensDayData.zongziArr[_loc2_]);
            _loc1_ = DataBackpackControl.getInstance().getCountBySubType(_loc3_.itemId);
            this.m_mcRewardVec[_loc2_].addOrUpdateIcon(_loc3_);
            if(_loc1_ <= 0)
            {
               this.m_mcRewardVec[_loc2_].getSelf().filters = ColorTool.FILTER_GREY_COLOR;
               this.m_mcRewardVec[_loc2_].buttonMode = false;
            }
            else
            {
               this.m_mcRewardVec[_loc2_].getSelf().filters = null;
               this.m_mcRewardVec[_loc2_].buttonMode = true;
            }
            _loc2_++;
         }
      }
   }
}

