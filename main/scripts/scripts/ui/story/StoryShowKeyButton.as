package ui.story
{
   import control.KeyControl;
   import flash.display.Sprite;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   
   public class StoryShowKeyButton extends Sprite
   {
      
      private const m_keyCode:Array = [68,87,65,83,75,74];
      
      private var m_buttonList:Array;
      
      private var m_step:int;
      
      public function StoryShowKeyButton(param1:int)
      {
         super();
         m_buttonList = [];
         setMode(param1);
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      private function setMode(param1:int) : void
      {
         var _loc2_:StoryKeyButton = null;
         switch(param1 - 1)
         {
            case 0:
               m_step = 0;
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_left_keyCode));
               _loc2_.x = -70;
               _loc2_.y = 70;
               m_buttonList[2] = _loc2_;
               this.addChild(_loc2_);
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_up_keyCode));
               _loc2_.x = -35;
               _loc2_.y = 35;
               m_buttonList[1] = _loc2_;
               this.addChild(_loc2_);
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_down_keyCode));
               _loc2_.x = -35;
               _loc2_.y = 70;
               m_buttonList[3] = _loc2_;
               this.addChild(_loc2_);
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_right_keyCode));
               _loc2_.x = 0;
               _loc2_.y = 70;
               _loc2_.blink = true;
               m_buttonList[0] = _loc2_;
               this.addChild(_loc2_);
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_attack_keyCode));
               _loc2_.x = 45;
               _loc2_.y = 60;
               m_buttonList[5] = _loc2_;
               this.addChild(_loc2_);
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_jump_keyCode));
               _loc2_.x = 80;
               _loc2_.y = 60;
               m_buttonList[4] = _loc2_;
               this.addChild(_loc2_);
               KeyControl.addKeyDownListener(onKeyDown);
               break;
            case 1:
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_attack_keyCode));
               _loc2_.x = -10;
               _loc2_.y = 0;
               m_buttonList[0] = _loc2_;
               this.addChild(_loc2_);
               break;
            case 2:
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_attack_keyCode));
               _loc2_.x = 0;
               _loc2_.y = 0;
               m_buttonList[0] = _loc2_;
               this.addChild(_loc2_);
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_jump_keyCode));
               _loc2_.x = 70;
               _loc2_.y = 0;
               m_buttonList[1] = _loc2_;
               this.addChild(_loc2_);
               break;
            case 3:
               _loc2_ = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_attack_keyCode));
               _loc2_.x = -10;
               _loc2_.y = 0;
               m_buttonList[0] = _loc2_;
               _loc2_.blink = true;
               this.addChild(_loc2_);
               break;
            case 4:
               _loc2_ = new StoryKeyButton("U");
               _loc2_.x = -10;
               _loc2_.y = 65;
               m_buttonList[0] = _loc2_;
               _loc2_.blink = true;
               this.addChild(_loc2_);
               break;
            default:
               throw new Error("在玩家头上的按键图标，不可识别的模式");
         }
      }
      
      private function onKeyDown(param1:int) : void
      {
         if(m_keyCode[m_step] == param1)
         {
            if(m_step < m_keyCode.length - 1)
            {
               (m_buttonList[m_step] as StoryKeyButton).blink = false;
               m_step = m_step + 1;
               (m_buttonList[m_step] as StoryKeyButton).blink = true;
            }
            else
            {
               KeyControl.removeKeyDownListener(onKeyDown);
            }
         }
      }
      
      public function changeMode(param1:int) : void
      {
         clear();
         setMode(param1);
      }
      
      public function clear() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.m_buttonList.length)
         {
            this.removeChild(m_buttonList[_loc1_]);
            _loc1_++;
         }
         m_buttonList = [];
      }
   }
}

