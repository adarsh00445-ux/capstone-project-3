import mongoose from 'mongoose';
const schema=new mongoose.Schema({email:{type:String,required:true,lowercase:true},codeHash:{type:String,required:true},payload:{type:Object,required:true},expiresAt:{type:Date,required:true,expires:0}},{timestamps:true});
export default mongoose.model('Otp',schema);
