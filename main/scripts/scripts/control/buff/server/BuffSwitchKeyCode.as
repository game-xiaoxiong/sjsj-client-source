package control.buff.server
{
   import cfg.*;
   import control.*;
   import control.buff.*;
   import data.*;
   import utils.*;
   
   public class BuffSwitchKeyCode extends AbsBuff
   {
      
      private var m_switchCode:Vector.<Array>;
      
      private const SWITCH_CODE_LEFT:String = "Left";
      
      private const SWITCH_CODE_RIGHT:String = "Right";
      
      private const SWITCH_CODE_UP:String = "Up";
      
      private const SWITCH_CODE_DOWN:String = "Down";
      
      private const SWITCH_CODE_ATTACK:String = "Attack";
      
      private const SWITCH_CODE_JUMP:String = "Jump";
      
      public function BuffSwitchKeyCode(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         var _loc1_:Array = null;
         var _loc2_:String = null;
         m_switchCode = new Vector.<Array>();
         if(m_roleData.id == GameData.me.id)
         {
            KeyControl.switchKeyCount++;
            KeyControl.setKey();
            for each(_loc2_ in m_data.values)
            {
               _loc1_ = StringUtil.extractStringToArray(_loc2_);
               m_switchCode.push(_loc1_);
               switchCode(_loc1_[0],_loc1_[1]);
            }
            trace("交换快捷键");
         }
         setColor();
         setStroke();
         setEffectAction();
         MessageControl.getInstance().sendBuffPos(m_roleData);
      }
      
      private function switchCode(param1:String, param2:String) : void
      {
         var _loc5_:String = checkKeyCode(param1);
         var _loc3_:String = checkKeyCode(param2);
         var _loc4_:int = int(KeyControl[_loc5_]);
         KeyControl[_loc5_] = KeyControl[_loc3_];
         KeyControl[_loc3_] = _loc4_;
      }
      
      private function checkKeyCode(param1:String) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case "Left":
               _loc2_ = "gMoveLeftCode";
               break;
            case "Right":
               _loc2_ = "gMoveRightCode";
               break;
            case "Up":
               _loc2_ = "gMoveUpCode";
               break;
            case "Down":
               _loc2_ = "gMoveDownCode";
               break;
            case "Attack":
               _loc2_ = "gAttack_Code";
               break;
            case "Jump":
               _loc2_ = "gJump_Code";
         }
         return _loc2_;
      }
      
      override public function destroy() : void
      {
         if(m_roleData.id == GameData.me.id)
         {
            KeyControl.switchKeyCount -= 1;
            if(KeyControl.switchKeyCount <= 0)
            {
               KeyControl.switchKeyCount = 0;
               KeyControl.setKey();
               trace("重置快捷键");
            }
         }
         super.destroy();
      }
   }
}

