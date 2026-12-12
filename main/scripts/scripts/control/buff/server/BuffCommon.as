package control.buff.server
{
   import control.KeyControl;
   import control.buff.AbsBuff;
   import data.BuffData;
   import ui.prompt.PromptControl;
   import utils.HashMap;
   import utils.StringUtil;
   
   public class BuffCommon extends AbsBuff
   {
      
      private var m_keyCodeHashMap:HashMap;
      
      private var m_blockArr:Array;
      
      public function BuffCommon(param1:BuffData)
      {
         super(param1);
         this.init();
      }
      
      private function initKeyCodeHashMap() : void
      {
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc1_:Array = null;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         m_keyCodeHashMap = new HashMap();
         _loc4_ = [KeyControl.gUse_1Code,KeyControl.gUse_2Code,KeyControl.gUse_3Code,KeyControl.gUse_4Code];
         m_keyCodeHashMap.put("ITEM",_loc4_);
         _loc2_ = [KeyControl.gAttack_1Code,KeyControl.gAttack_2Code,KeyControl.gAttack_3Code,KeyControl.gAttack_5Code];
         m_keyCodeHashMap.put("SKILL",_loc2_);
         _loc5_ = [KeyControl.gAttack_Code];
         m_keyCodeHashMap.put("ATTACK",_loc5_);
         _loc1_ = [KeyControl.gAttack_4Code];
         m_keyCodeHashMap.put("ORBMENT",_loc1_);
         _loc3_ = [KeyControl.gJump_Code];
         m_keyCodeHashMap.put("JUMP",_loc3_);
         _loc6_ = [KeyControl.gMoveDownCode,KeyControl.gMoveLeftCode,KeyControl.gMoveRightCode,KeyControl.gMoveUpCode];
         m_keyCodeHashMap.put("MOVE",_loc6_);
      }
      
      private function analysisSubBuff(param1:Array) : void
      {
         var _loc2_:* = param1[0];
         if("RESTRICT" === _loc2_)
         {
            m_blockArr.push(param1[1]);
         }
      }
      
      private function init() : void
      {
         var _loc1_:Array = null;
         setColor();
         setStroke();
         setEffectAction();
         initKeyCodeHashMap();
         m_blockArr = [];
         for each(var _loc2_:String in m_data.values)
         {
            _loc1_ = StringUtil.extractStringToArray(_loc2_);
            analysisSubBuff(_loc1_);
         }
      }
      
      override public function blockKeyMove(param1:int) : Boolean
      {
         return super.blockKeyMove(param1);
      }
      
      override public function blockKeyDown(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_blockArr.length)
         {
            _loc4_ = m_keyCodeHashMap.getValue(m_blockArr[_loc2_]);
            if(_loc4_ == null)
            {
               PromptControl.getInstance().debugText("禁止按键buff配了一个不存在的字段" + m_blockArr[_loc2_].toString(),1);
            }
            else
            {
               _loc3_ = 0;
               while(_loc3_ < _loc4_.length)
               {
                  if(KeyControl.switchKeyCount > 0)
                  {
                     if(param1 == 74)
                     {
                        param1 = 75;
                     }
                     else if(param1 == 75)
                     {
                        param1 = 74;
                     }
                  }
                  if(param1 == _loc4_[_loc3_])
                  {
                     return true;
                  }
                  _loc3_++;
               }
            }
            _loc2_++;
         }
         return false;
      }
   }
}

