package net
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.soul.CatchData;
   import data.soul.SoulSlotXmlData;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import net.protocol.Msg;
   import soulCatch.CatchControl;
   import soulCatch.CatchDataModel;
   import soulCatch.CatchSelect;
   import soulCatch.base.PromptMsgBag;
   
   public class LearnSkillCallBack
   {
      
      public function LearnSkillCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         AbsGateway.register(Msg.ST_GET_CATCH_SOULLIST,updateCatchList);
         AbsGateway.register(Msg.ST_CATCH_SOUL,updateCatchResult);
         AbsGateway.register(Msg.ST_BUY_WINE,buyWineResult);
         AbsGateway.register(Msg.ST_SEL_SOUL_CATCH,tokenResult);
      }
      
      public static function updateCatchList(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:Dictionary = new Dictionary();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc5_[_loc6_] = _loc7_;
            _loc4_++;
         }
         CatchDataModel.getInstance().changeCatchList(_loc2_,_loc5_);
      }
      
      public static function updateCatchResult(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         CatchDataModel.getInstance().catchResult(_loc2_,_loc3_,_loc4_,_loc5_,_loc6_);
      }
      
      public static function buyWineResult(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         CatchControl.getInstance().buyWineResult(_loc2_,_loc3_);
      }
      
      public static function tokenResult(param1:ByteArray) : void
      {
         var _loc7_:CatchData = null;
         var _loc8_:PromptMsgBag = null;
         var _loc9_:SoulSlotXmlData = null;
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         CatchDataModel.getInstance().leftCount = _loc5_;
         CatchDataModel.getInstance().jindingLeftCount = _loc6_;
         if(_loc2_ == 0)
         {
            _loc7_ = CatchDataModel.getInstance().getCatchDataBySoulId(_loc4_);
            CatchDataModel.getInstance().updateCRate(_loc3_);
            if(!_loc7_)
            {
               throw new Error("返回的猎魂SoulId不存在:" + _loc4_);
            }
            CatchSelect.m_soulSlotData = _loc7_;
            CatchControl.getInstance().closePanel();
            CatchControl.getInstance().openCatchPanel();
         }
         else if(_loc2_ == 1)
         {
            CatchControl.getInstance().openWindowNoToken(1,"",_loc4_);
         }
         else if(_loc2_ == 2)
         {
            _loc8_ = new PromptMsgBag();
            PromptWindowControl.getInstance().prompt(_loc8_);
         }
         else if(_loc2_ == 3)
         {
            _loc9_ = GameData.g_soulKeyBox.getValue(_loc4_);
            if(!_loc9_)
            {
               return;
            }
            CatchControl.getInstance().openWindowNoToken(0,_loc9_.name,_loc4_);
         }
      }
   }
}

