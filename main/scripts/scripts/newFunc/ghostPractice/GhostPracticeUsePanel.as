package newFunc.ghostPractice
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class GhostPracticeUsePanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnOk:SimpleButton;
      
      private var m_itemVec:Vector.<F_absGrid>;
      
      private var m_btnReduce:SimpleButton;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_txtCount:F_limitNumberInput;
      
      private var m_item:int;
      
      private var m_count:int;
      
      private var m_maxCount:int;
      
      public var m_index:int;
      
      public function GhostPracticeUsePanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_GhostPractice_UseItem") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnOk = m_content["fla_btnOk"];
         m_btnOk.addEventListener("click",onBtnOkClicked);
         m_btnReduce = m_content["fla_btnReduce"];
         m_btnReduce.addEventListener("click",onBtnReduceClicked);
         m_btnAdd = m_content["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onBtnAddClicked);
         m_itemVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 2)
         {
            _loc2_ = new F_absGrid(_loc1_,m_content["fla_itemGrid" + _loc1_]);
            m_itemVec.push(_loc2_);
            _loc1_++;
         }
         m_txtCount = new F_limitNumberInput(m_content["fla_txtCount"]);
         this.m_txtCount.addEventListener("change",this.onInputChangeHandler);
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         reset();
         resetAfterLoad();
      }
      
      private function onInputChangeHandler(param1:Event) : void
      {
         this.m_count = int(this.m_txtCount.text);
         this.setCountTxt();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "GhostPractice";
         m_className = "SJ_GhostPractice_UseItem";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.reset();
         this.visible = false;
      }
      
      private function onBtnOkClicked(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc4_:String = null;
         _loc4_ = null;
         if(GhostPracticeControl.getInstance().ghostSpecId == "")
         {
            _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(GhostPracticeControl.getInstance().ghostSoulId);
            _loc4_ = "执念";
            if(_loc2_.isGhost == 1)
            {
               _loc4_ = "机缘";
            }
            PromptControl.getInstance().autoDestroyText("需要将" + _loc4_ + _loc2_.name + "放置入" + _loc4_ + "槽才能开始修行");
            return;
         }
         if(this.m_count == 0)
         {
            PromptControl.getInstance().autoDestroyText("选择使用材料数量");
            return;
         }
         if(this.m_count > this.m_maxCount)
         {
            PromptControl.getInstance().autoDestroyText("材料数量不足");
            return;
         }
         var _loc3_:int = int(GhostPracticeControl.getInstance().practiceProgressList[this.m_index - 1]);
         if(_loc3_ >= 10000)
         {
            PromptControl.getInstance().autoDestroyText("当前修行进度已满");
            return;
         }
         GhostPracticeSend.sendGhostPractice(this.m_item,this.m_count);
      }
      
      private function onBtnReduceClicked(param1:MouseEvent) : void
      {
         if(this.m_count > 0)
         {
            this.m_count--;
            this.setCountTxt();
         }
      }
      
      private function onBtnAddClicked(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         trace(" add  add");
         if(this.m_maxCount == 0)
         {
            PromptControl.getInstance().autoDestroyText("材料数量不足");
            _loc2_ = MallDataControl.getInstance().getMallDataByPropId(m_item);
            ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
            return;
         }
         if(this.m_count < this.m_maxCount)
         {
            this.m_count++;
            this.setCountTxt();
         }
      }
      
      public function refresh(param1:int) : void
      {
         this.reset();
         m_index = param1;
         refreshCostItemCount(param1);
         m_txtCount.limitMaxNum = 99;
         this.setFocus(true);
      }
      
      public function refreshCostItemCount(param1:int) : void
      {
         var _loc8_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:Object = GhostPracticeControl.getInstance().ghostPracticeXml;
         switch(param1 - 1)
         {
            case 0:
               this.m_item = int(_loc4_["Del1"]);
               break;
            case 1:
               this.m_item = int(_loc4_["Del2"]);
               break;
            case 2:
               this.m_item = int(_loc4_["Del3"]);
         }
         _loc6_ = 0;
         while(_loc6_ < GhostPracticeControl.getInstance().practiceItemList.length)
         {
            _loc2_ = GhostPracticeControl.getInstance().practiceItemList[_loc6_];
            if(_loc2_ && _loc2_[0] == this.m_item)
            {
               _loc7_ = int(_loc2_[1]);
               break;
            }
            _loc6_++;
         }
         _loc5_ = 0;
         while(_loc5_ < 1)
         {
            _loc8_ = m_itemVec[_loc5_];
            _loc3_ = GameData.g_propList.getProp(this.m_item);
            _loc3_.curHeapNum = _loc7_;
            _loc8_.addOrUpdateIcon(_loc3_);
            if(_loc7_ > 0)
            {
               _loc8_.content.filters = null;
            }
            else
            {
               _loc8_.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_maxCount = _loc7_;
            _loc5_++;
         }
      }
      
      private function setCountTxt() : void
      {
         this.m_txtCount.text = this.m_count.toString();
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         this.m_count = 0;
         this.m_item = 0;
         _loc1_ = 0;
         while(_loc1_ < m_itemVec.length)
         {
            m_itemVec[_loc1_].content.filters = null;
            (m_itemVec[_loc1_] as F_absGrid).addOrUpdateIcon(null);
            _loc1_++;
         }
         this.setCountTxt();
      }
      
      public function setFocus(param1:Boolean) : void
      {
         this.m_txtCount.sem_textocus(param1);
         this.m_txtCount.setSelection(this.m_txtCount.text.length,this.m_txtCount.text.length);
      }
   }
}

