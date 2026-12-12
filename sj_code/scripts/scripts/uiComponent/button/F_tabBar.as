package uiComponent.button
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import uiComponent.F_displayPlugin;
   import wx.events.ItemClickEvent;
   
   public class F_tabBar extends F_displayPlugin
   {
      
      private var m_buttons:Vector.<F_button>;
      
      private var m_bindingDispsDic:Dictionary;
      
      private var m_curButton:F_button;
      
      private var m_curBindingDisp:DisplayObject;
      
      private var m_selectIndex:int = -1;
      
      private var m_selectName:String;
      
      private var m_isCheckSameBtn:Boolean = true;
      
      public function F_tabBar()
      {
         super(null);
      }
      
      public function get buttons() : Vector.<F_button>
      {
         return this.m_buttons;
      }
      
      public function get selectIndex() : int
      {
         return this.m_selectIndex;
      }
      
      public function set selectIndex(param1:int) : void
      {
         if(param1 > this.m_buttons.length)
         {
            if(Boolean(this.m_curButton))
            {
               this.m_curButton.selected = false;
            }
            return;
         }
         if(param1 <= 0)
         {
            if(Boolean(this.m_curButton))
            {
               this.m_curButton.selected = false;
            }
            return;
         }
         if(this.m_isCheckSameBtn && this.m_selectIndex == param1)
         {
            return;
         }
         this.m_selectIndex = param1;
         if(Boolean(this.m_curButton))
         {
            this.m_curButton.selected = false;
         }
         if(Boolean(this.m_curBindingDisp))
         {
            this.m_curBindingDisp.visible = false;
         }
         this.m_curButton = this.m_buttons[this.m_selectIndex - 1] as F_button;
         this.m_curButton.selected = true;
         this.m_selectName = this.m_curButton.name;
         if(this.m_bindingDispsDic[this.m_curButton] != null)
         {
            this.m_curBindingDisp = this.m_bindingDispsDic[this.m_curButton];
            this.m_curBindingDisp.visible = true;
         }
         this.dispatchItemEvent();
      }
      
      public function setSelectIndexWithoutDispatchEvent(param1:int) : void
      {
         if(param1 > this.m_buttons.length)
         {
            return;
         }
         if(this.m_selectIndex == param1)
         {
            return;
         }
         if(Boolean(this.m_curButton))
         {
            this.m_curButton.selected = false;
         }
         if(Boolean(this.m_curBindingDisp))
         {
            this.m_curBindingDisp.visible = false;
         }
         this.m_selectIndex = param1;
         this.m_curButton = this.m_buttons[this.m_selectIndex - 1] as F_button;
         this.m_curButton.selected = true;
         this.m_selectName = this.m_curButton.name;
         if(this.m_bindingDispsDic[this.m_curButton] != null)
         {
            this.m_curBindingDisp = this.m_bindingDispsDic[this.m_curButton];
            this.m_curBindingDisp.visible = true;
         }
      }
      
      public function setButtonEnable(param1:int, param2:Boolean) : void
      {
         if(param1 > this.m_buttons.length)
         {
            return;
         }
         if(this.m_selectIndex == param1)
         {
            return;
         }
         (this.m_buttons[param1 - 1] as F_button).enabled = param2;
      }
      
      public function setButtonGrey(param1:int, param2:Boolean) : void
      {
         if(param1 > this.m_buttons.length)
         {
            return;
         }
         if(this.m_selectIndex == param1)
         {
            return;
         }
         (this.m_buttons[param1 - 1] as F_button).m_isGrey = param2;
      }
      
      public function setButtonVisible(param1:int, param2:Boolean, param3:Boolean = false) : void
      {
         if(param1 > this.m_buttons.length)
         {
            return;
         }
         if(this.m_selectIndex == param1 && param3 == false)
         {
            return;
         }
         (this.m_buttons[param1 - 1] as F_button).visible = param2;
      }
      
      public function get curTabName() : String
      {
         return this.m_selectName;
      }
      
      public function clearSelectItem() : void
      {
         this.m_selectIndex = 0;
         this.m_selectName = "";
         if(Boolean(this.m_curButton))
         {
            this.m_curButton.selected = false;
            this.m_curButton = null;
         }
         if(Boolean(this.m_curBindingDisp))
         {
            this.m_curBindingDisp.visible = false;
            this.m_curBindingDisp = null;
         }
      }
      
      override protected function initialize() : void
      {
         this.m_buttons = new Vector.<F_button>();
         this.m_bindingDispsDic = new Dictionary();
      }
      
      public function pushButton(param1:F_button, param2:DisplayObject = null) : void
      {
         if(Boolean(param1))
         {
            this.m_bindingDispsDic[param1] = param2;
            if(Boolean(param2))
            {
               param2.visible = false;
            }
            this.m_buttons.push(param1);
            param1.addDisObjectEventListener(MouseEvent.MOUSE_DOWN,this.btn_clickHandler);
            param1.index = this.m_buttons.length;
         }
      }
      
      public function pushSimpleBtn(param1:SimpleButton, param2:String = "") : void
      {
         var _loc3_:F_button = new F_button(param1);
         _loc3_.name = param2;
         this.pushButton(_loc3_);
      }
      
      public function createByNameArr(param1:DisplayObjectContainer, param2:Array) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            this.pushSimpleBtn(param1[param2[_loc3_]],param2[_loc3_]);
            _loc3_++;
         }
      }
      
      public function setButtonVector(param1:Vector.<F_button>) : void
      {
         var _loc2_:F_button = null;
         var _loc3_:int = 0;
         if(Boolean(param1))
         {
            this.m_buttons = param1;
            _loc3_ = 0;
            while(_loc3_ < this.m_buttons.length)
            {
               _loc2_ = this.m_buttons[_loc3_];
               _loc2_.index = _loc3_ + 1;
               _loc2_.addDisObjectEventListener(MouseEvent.MOUSE_DOWN,this.btn_clickHandler);
               _loc3_++;
            }
         }
      }
      
      private function btn_clickHandler(param1:MouseEvent) : void
      {
         var _loc3_:F_button = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         for each(_loc3_ in this.m_buttons)
         {
            if(_loc3_.button == _loc2_)
            {
               break;
            }
         }
         if(this.m_isCheckSameBtn && this.m_curButton == _loc3_)
         {
            return;
         }
         if(Boolean(this.m_curButton))
         {
            this.m_curButton.selected = false;
         }
         if(Boolean(this.m_curBindingDisp))
         {
            this.m_curBindingDisp.visible = false;
         }
         this.m_curButton = _loc3_;
         this.m_curButton.selected = true;
         this.m_selectIndex = this.m_curButton.index;
         this.m_selectName = this.m_curButton.name;
         if(this.m_bindingDispsDic[this.m_curButton] != null)
         {
            this.m_curBindingDisp = this.m_bindingDispsDic[this.m_curButton];
            this.m_curBindingDisp.visible = true;
         }
         this.dispatchItemEvent();
      }
      
      private function dispatchItemEvent() : void
      {
         var _loc1_:ItemClickEvent = new ItemClickEvent(ItemClickEvent.ITEM_CLICK);
         _loc1_.index = this.m_selectIndex;
         _loc1_.label = this.m_selectName;
         dispatchEvent(_loc1_);
      }
      
      public function addClickListener(param1:Function) : void
      {
         this.addEventListener(ItemClickEvent.ITEM_CLICK,param1);
      }
      
      public function resetSelectedButton() : void
      {
         if(Boolean(this.m_curButton))
         {
            this.m_curButton.selected = false;
            this.m_curButton = null;
         }
         if(Boolean(this.m_curBindingDisp))
         {
            this.m_curBindingDisp.visible = false;
            this.m_curBindingDisp = null;
         }
         this.m_selectIndex = 0;
         this.m_selectName = "";
      }
      
      public function removeClickListener(param1:Function) : void
      {
         this.removeEventListener(ItemClickEvent.ITEM_CLICK,param1);
      }
      
      public function get isCheckSameBtn() : Boolean
      {
         return this.m_isCheckSameBtn;
      }
      
      public function set isCheckSameBtn(param1:Boolean) : void
      {
         this.m_isCheckSameBtn = param1;
      }
   }
}

