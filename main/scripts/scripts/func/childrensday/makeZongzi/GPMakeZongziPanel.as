package func.childrensday.makeZongzi
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.childrensday.ChildrensDayData;
   import func.childrensday.ChildrensDayModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class GPMakeZongziPanel extends F_window
   {
      
      private var m_txtMoonCakeNum:F_label;
      
      private var m_btnMinus:F_button;
      
      private var m_btnAdd:F_button;
      
      private var m_textItemNum:TextField;
      
      private var m_btnOK:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_txtTip:F_label;
      
      private var m_cost:int;
      
      private var m_currentCount:int = -1;
      
      private var m_currentShowCost:int = -1;
      
      public function GPMakeZongziPanel()
      {
         super();
         hasMask = true;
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
         this.x = 160;
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GPMake_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         m_txtMoonCakeNum = new F_label(m_mainView["fla_txtMoonCakeNum"] as TextField);
         m_btnMinus = new F_button(m_mainView["fla_btnMinus"] as SimpleButton);
         m_btnAdd = new F_button(m_mainView["fla_btnAdd"] as SimpleButton);
         m_textItemNum = m_mainView["fla_textItemNum"] as TextField;
         m_btnOK = new F_button(m_mainView["fla_btnOK"] as SimpleButton);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         m_txtTip = new F_label(m_mainView["fla_txtTip"] as TextField);
         m_textItemNum.restrict = "0-9";
         m_textItemNum.maxChars = 2;
         this.m_textItemNum.addEventListener("keyDown",onKeyDown);
         this.m_textItemNum.addEventListener("change",onTextChange);
         this.m_btnAdd.addEventListener("click",onAddCount);
         this.m_btnMinus.addEventListener("click",onMinusCount);
         m_btnOK.addEventListener("click",onConfirm);
         m_btnCancel.addEventListener("click",onCancel);
      }
      
      private function onAddCount(param1:MouseEvent) : void
      {
         this.m_currentCount++;
         this.m_textItemNum.text = this.m_currentCount.toString();
         this.refresh();
      }
      
      private function onMinusCount(param1:MouseEvent) : void
      {
         if(this.m_currentCount > 0)
         {
            this.m_currentCount--;
            this.m_textItemNum.text = this.m_currentCount.toString();
            this.refresh();
         }
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         if(this.m_currentCount <= 0)
         {
            PromptControl.getInstance().autoDestroyText("制作数量不能为0");
            return;
         }
         if(!ChildrensDayModule.getInstance().checkMaterialEnough(this.m_cost,this.m_currentCount))
         {
            PromptControl.getInstance().autoDestroyText("制作粽子所需的材料不足");
            return;
         }
         ChildrensDayModule.getInstance().requestMake(ChildrensDayData.zongziArr[this.m_cost],this.m_currentCount);
         this.windowClose();
      }
      
      private function onCancel(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onTextChange(param1:Event) : void
      {
         if(this.m_currentCount != int(this.m_textItemNum.text))
         {
            m_currentCount = int(this.m_textItemNum.text);
            this.refresh();
         }
      }
      
      public function setCostAndOpen(param1:int) : void
      {
         this.m_cost = param1;
         this.show();
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc3_:PropBaseData = null;
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         var _loc2_:int = ChildrensDayModule.getInstance().checkMaxCount(this.m_cost);
         if(m_currentCount == -1)
         {
            this.m_currentCount = _loc2_;
            this.m_textItemNum.text = _loc2_.toString();
            this.m_txtTip.text = "";
         }
         else if(m_currentCount == 0)
         {
            this.m_txtTip.text = "制作数量不能为0";
         }
         else if(m_currentCount > _loc2_)
         {
            this.m_txtTip.text = "最多可制作" + _loc2_ + "个";
         }
         else
         {
            this.m_txtTip.text = "";
         }
         if(this.m_currentShowCost != this.m_cost)
         {
            _loc1_ = int(ChildrensDayData.zongziArr[this.m_cost]);
            _loc3_ = GameData.g_propList.getProp(_loc1_);
            if(_loc3_)
            {
               this.m_txtMoonCakeNum.text = "输入要制作的" + _loc3_.name + "数量:";
            }
            this.m_currentShowCost = this.m_cost;
         }
      }
      
      override public function hide() : void
      {
         this.m_currentCount = -1;
         super.hide();
      }
   }
}

