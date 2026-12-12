package func.barracks.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import risk.sociaty.RickSociatyNameRequest;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class GodCampSend
   {
      
      private static var m_external_notice:String;
      
      private static var m_internal_notice:String;
      
      private static var index1:Boolean = false;
      
      private static var index2:Boolean = false;
      
      public function GodCampSend()
      {
         super();
      }
      
      public static function requestBarracksLocal() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30527);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_barracks_donate(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(30553);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function request_barracks_bless(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30585);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_upgrade_barracks_blessing(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30587);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_bless_pray(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30589);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_rename_barracks(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30579);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_transfer_barracks(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30582);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_upgrade_barracks() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30551);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBarracksRemote(param1:int = 0, param2:int = 0) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30529);
         _loc3_.writeInt(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_search_barracks(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30555);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_applicant_join_barracks(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30557);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_cancel_applicant_barracks(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30559);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_handle_barracks_applicant(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30561);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_update_barracks_notice(param1:String, param2:String) : void
      {
         if(param1 == "" && param2 == "")
         {
            PromptControl.getInstance().autoDestroyText("未输入公告");
            return;
         }
         m_external_notice = param1;
         m_internal_notice = param2;
         handler1(param1);
         handler2(param2);
      }
      
      private static function handler1(param1:String) : void
      {
         var nition:String = param1;
         index1 = false;
         var onOKBtnClick:Function = function():void
         {
            trace("++++++++++++++++++++");
            index1 = true;
            doSend();
         };
         var failCallback:Function = function():void
         {
         };
         RickSociatyNameRequest.checkName(nition,onOKBtnClick,failCallback,true,true);
      }
      
      private static function handler2(param1:String) : void
      {
         var nition:String = param1;
         index2 = false;
         var onOKBtnClick:Function = function():void
         {
            trace("++++++++++++++++++++");
            index2 = true;
            doSend();
         };
         var failCallback:Function = function():void
         {
         };
         RickSociatyNameRequest.checkName(nition,onOKBtnClick,failCallback,true,true);
      }
      
      private static function doSend() : void
      {
         var _loc1_:ByteArray = null;
         if(index1 && index2)
         {
            _loc1_ = BufferFactory.createBufferEx(30563);
            _loc1_.writeUTF(StringUtil.getMaskWord().KeyWord(m_external_notice));
            _loc1_.writeUTF(StringUtil.getMaskWord().KeyWord(m_internal_notice));
            SendData.sendGameData(_loc1_);
         }
      }
      
      public static function requestCommanderReward(param1:int, param2:int, param3:int = 0) : void
      {
      }
      
      public static function requestMemberReward(param1:int) : void
      {
      }
      
      public static function requestKickSoldier(param1:int, param2:int = 1) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30545);
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestQuitBarracks() : void
      {
      }
      
      public static function request_recommended_barracks_list() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30515);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCreateBarracks(param1:String = "", param2:int = 1) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30543);
         _loc3_.writeUTF(param1);
         _loc3_.writeInt(param2 + 1);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestJoinBarracks() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30533);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBarracksRecruit() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30531);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterBarracksRecruit() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30533);
         SendData.sendGameData(_loc1_);
      }
      
      public static function askForBarracks(param1:int, param2:int, param3:String, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(30539);
         _loc5_.writeShort(param1);
         _loc5_.writeUnsignedInt(param2);
         _loc5_.writeUTF(param3);
         _loc5_.writeShort(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function answerForBarracks(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int) : void
      {
         var _loc7_:ByteArray = BufferFactory.createBufferEx(30541);
         _loc7_.writeShort(param1);
         _loc7_.writeUnsignedInt(param2);
         _loc7_.writeUTF(param3);
         _loc7_.writeShort(param4);
         _loc7_.writeShort(param5);
         _loc7_.writeInt(param6);
         SendData.sendGameData(_loc7_);
      }
      
      public static function request_quit_barracks() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30549);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_refresh_barracks_mission() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30565);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_take_barracks_misssion(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30567);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_get_barracks_mission_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30569);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_barracks_change_member_type(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30571);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_dismiss_barracks(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30573);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_get_barracks_energy() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30575);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_get_barracks_vitality() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30577);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_buy_barracks_icon(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30592);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_set_barracks_icon(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30594);
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            if(param1[_loc3_] > 0)
            {
               _loc2_.writeInt(param1[_loc3_]);
            }
            else
            {
               _loc2_.writeInt(0);
            }
            _loc3_++;
         }
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_set_impeach() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30978);
         SendData.sendGameData(_loc1_);
      }
   }
}

